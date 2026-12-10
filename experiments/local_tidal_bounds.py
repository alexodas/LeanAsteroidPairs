"""Exact-rational enclosures for local differential-force sensitivity.
No external dependencies. This is a fixed-separation force subproblem,
not an orbital certificate or an Ammann–Beenker tiling generator.
"""
from fractions import Fraction as F
from math import isqrt

SCALE = 10**20


def sqrt_lo(x):
    assert x >= 0
    return F(isqrt(x.numerator*SCALE**2//x.denominator), SCALE)


def sqrt_hi(x):
    return sqrt_lo(x)+F(1,SCALE)


class I:
    """Closed rational interval, operations with exact endpoints."""
    def __init__(self, lo, hi=None):
        self.lo, self.hi = F(lo), F(lo if hi is None else hi)
        assert self.lo <= self.hi

    @staticmethod
    def of(x):
        return x if isinstance(x,I) else I(x)

    def __add__(self, other):
        y = I.of(other)
        return I(self.lo+y.lo,self.hi+y.hi)

    __radd__ = __add__

    def __neg__(self):
        return I(-self.hi,-self.lo)

    def __sub__(self,other):
        return self+-I.of(other)

    def __mul__(self,other):
        y = I.of(other)
        z = [a*b for a in (self.lo,self.hi) for b in (y.lo,y.hi)]
        return I(min(z),max(z))

    __rmul__ = __mul__

    def __truediv__(self,other):
        y = I.of(other)
        assert y.lo > 0
        return self*I(1/y.hi,1/y.lo)

    def square(self):
        return I(0 if self.lo <= 0 <= self.hi else min(self.lo**2,self.hi**2),
                 max(self.lo**2,self.hi**2))

    def sqrt(self):
        return I(sqrt_lo(self.lo),sqrt_hi(self.hi))

    def abs_hi(self):
        return max(abs(self.lo),abs(self.hi))


def add(x,y): return tuple(a+b for a,b in zip(x,y))
def sub(x,y): return tuple(a-b for a,b in zip(x,y))
def smul(s,x): return tuple(a*s for a in x)
def dot(x,y): return sum(a*b for a,b in zip(x,y))
def norm2(x): return sum(a.square() for a in x)
def norm_hi(x): return sqrt_hi(norm2(x).hi)
def cross(x,y):
    a,b,c=x; d,e,f=y
    return (b*f-c*e,c*d-a*f,a*e-b*d)

MU=F(1000)
ALPHA,BETA=F(1,3),F(2,3)
Q=tuple(map(I,(2,0,0)))
P=F(2)
CENTER=tuple(map(I,(1,10,2)))
SQRT2=I(sqrt_lo(F(2)),sqrt_hi(F(2)))
COS=I(1)/SQRT2
DIRECTION=(I(1),I(0),I(0))


def field(x):
    r2=norm2(x)
    return smul(I(-MU)/(r2*r2.sqrt()),x)


def tide(b):
    return sub(field(add(b,smul(BETA,Q))),field(sub(b,smul(ALPHA,Q))))


def jac_apply(x,v):
    r2=norm2(x)
    return smul(I(MU)/(r2*r2.sqrt()),sub(smul(3*dot(x,v)/r2,x),v))


def tide_jac_apply(b,v):
    return sub(jac_apply(add(b,smul(BETA,Q)),v),jac_apply(sub(b,smul(ALPHA,Q)),v))


def bounds(shape,h):
    h=I.of(h)
    hmax=h.hi
    e=smul(h,DIRECTION)
    f=smul(h,(I(0),I(1),I(0)) if shape=='square' else (COS,COS,I(0)))
    shifts=[smul(F(1,2),add(smul(i,e),smul(j,f))) for i in (-1,1) for j in (-1,1)]
    vertices=[add(CENTER,v) for v in shifts]
    radius=max(map(norm_hi,shifts))
    # q is parallel to x. Every pair segment in the cell retains y,z.
    ymin=min(v[1].lo for v in vertices)
    assert ymin>0
    d=sqrt_lo(ymin**2+4)
    # Universal common-displacement estimate, with the same local clearance.
    universal=6*MU*P*radius/d**4
    # W = r2^2-r1^2 is affine in b; norm(b cross q) is convex in b.
    W=max((2*dot(v,Q)+(BETA-ALPHA)*P**2).abs_hi() for v in vertices)
    C=max(norm_hi(cross(v,Q)) for v in vertices)
    A=3*MU*W/(2*d**5)
    Z=4*MU**2*C**2/d**10
    K=(A+3*sqrt_hi(A*A+Z))/2
    geometric=K*radius
    # The second derivative of F has norm <= 12 MU/d^4 on C.
    directional=max(norm_hi(tide_jac_apply(CENTER,v)) for v in shifts)+6*MU*radius**2/d**4
    ref=tide(CENTER)
    sampled=max(norm_hi(sub(tide(v),ref)) for v in vertices)
    interpolated=sampled+3*MU*hmax**2/d**4
    # Triangulate the rhombus along its short diagonal. Its two
    # circumradii squared are h²/(2+sqrt(2)); the square gives h²/2.
    triangle_factor=F(1,2) if shape=="square" else 1/(2+SQRT2.lo)
    triangular=sampled+6*MU*hmax**2*triangle_factor/d**4
    return d,radius,universal,geometric,directional,interpolated,triangular,sampled


if __name__=='__main__':
    print('shape level clearance R109 local-J directional-Taylor bilinear triangular vertex-upper')
    scale=SQRT2-1
    for shape in ('square','rhombus'):
        h=I(1)
        for k in range(4):
            d,r,base,geo,tay,interp,tri,samp=bounds(shape,h)
            assert geo < base
            assert tri <= interp
            print(shape,k,*(f'{float(x):.9f}' for x in (d,base,geo,tay,interp,tri,samp)))
            h=h*scale

# Exact algebraic coordinates for a finite silver-ratio square dissection.
# Decoration/matching rules for an infinite tiling are not certified here.
class Q2:
    def __init__(self,a=0,b=0):
        self.a,self.b=F(a),F(b)
    @staticmethod
    def of(x): return x if isinstance(x,Q2) else Q2(x)
    def __add__(self,y):
        y=Q2.of(y)
        return Q2(self.a+y.a,self.b+y.b)
    __radd__=__add__
    def __neg__(self): return Q2(-self.a,-self.b)
    def __sub__(self,y): return self+-Q2.of(y)
    def __rsub__(self,y): return Q2.of(y)+-self
    def __mul__(self,y):
        y=Q2.of(y)
        return Q2(self.a*y.a+2*self.b*y.b,self.a*y.b+self.b*y.a)
    __rmul__=__mul__
    def __eq__(self,y):
        y=Q2.of(y)
        return (self.a,self.b)==(y.a,y.b)
    def __hash__(self): return hash((self.a,self.b))
    def sign(self):
        a,b=self.a,self.b
        if a>=0 and b>=0: return int(a>0 or b>0)
        if a<=0 and b<=0: return -int(a<0 or b<0)
        if a>0: return (a*a>2*b*b)-(a*a<2*b*b)
        return (2*b*b>a*a)-(2*b*b<a*a)
    def __lt__(self,y): return (self-Q2.of(y)).sign()<0
    def interval(self): return I(self.a)+self.b*SQRT2


def area2(poly):
    return sum(x[0]*y[1]-x[1]*y[0] for x,y in zip(poly,poly[1:]+poly[:1]))


def separates(p,q):
    # Separating-axis test on convex polygon edge normals; touching allowed.
    for a,b in zip(p,p[1:]+p[:1]):
        dx,dy=b[0]-a[0],b[1]-a[1]
        pp=[-dy*x+dx*y for x,y in p]
        qq=[-dy*x+dx*y for x,y in q]
        if not min(qq)<max(pp) or not min(pp)<max(qq): return True
    return False


def check_partition(cells):
    polys=[p for _,_,p in cells]
    for kind,h,p in cells:
        def dist2(x,y):
            return (x[0]-y[0])*(x[0]-y[0])+(x[1]-y[1])*(x[1]-y[1])
        edges=sorted(dist2(a,b) for a,b in zip(p,p[1:]+p[:1]))
        h2=h*h
        if kind=="triangle":
            assert edges==[h2,h2,2*h2]
        else:
            assert edges==[h2]*4
            diagonals=sorted((dist2(p[0],p[2]),dist2(p[1],p[3])))
            if kind=="square":
                assert diagonals==[2*h2,2*h2]
            else:
                assert diagonals==[Q2(2,-1)*h2,Q2(2,1)*h2]
        assert Q2(0)<area2(p)
        for x,y in p:
            assert not x<Q2(0) and not Q2(1)<x
            assert not y<Q2(0) and not Q2(1)<y
        for i in range(len(p)):
            a,b,c=p[i],p[(i+1)%len(p)],p[(i+2)%len(p)]
            assert Q2(0)<(b[0]-a[0])*(c[1]-b[1])-(b[1]-a[1])*(c[0]-b[0])
    for i,p in enumerate(polys):
        for q in polys[:i]: assert separates(p,q) or separates(q,p)
    assert sum(map(area2,polys))==2


def silver_cells():
    # Work in the inflated square [0,lambda]^2; rotate the bottom
    # triangle and rhombus through successive quarter turns, then deflate.
    L=Q2(1,1); u=Q2(0,F(1,2)); s=Q2(-1,1)
    triangle=[(Q2(0),Q2(0)),(2*u,Q2(0)),(u,u)]
    rhombus=[(2*u,Q2(0)),(L,Q2(0)),(L-u,u),(u,u)]
    central=[(u,u),(u+1,u),(u+1,u+1),(u,u+1)]
    cells=[('square',s,central)]
    for _ in range(4):
        cells.extend([('triangle',s,triangle),('rhombus',s,rhombus)])
        triangle=[(L-y,x) for x,y in triangle]
        rhombus=[(L-y,x) for x,y in rhombus]
    return [(kind,h,[(s*x,s*y) for x,y in p]) for kind,h,p in cells]


def dyadic_cells(n):
    h=Q2(F(1,n))
    return [('square',h,[(Q2(F(i+a,n)),Q2(F(j+b,n)))
                           for a,b in ((0,0),(1,0),(1,1),(0,1))])
            for i in range(n) for j in range(n)]


def compare_partition(cells):
    check_partition(cells)
    ref=tide(CENTER); cache={}
    upper=[]
    for kind,h,p in cells:
        hmax=h.interval().hi
        vertices=[add(CENTER,(x.interval()-F(1,2),y.interval()-F(1,2),I(0))) for x,y in p]
        ymin=min(v[1].lo for v in vertices)
        d=sqrt_lo(ymin**2+4)
        for xy,v in zip(p,vertices):
            if xy not in cache: cache[xy]=norm_hi(sub(tide(v),ref))
        factor=1/(2+SQRT2.lo) if kind=='rhombus' else F(1,2)
        upper.append(max(cache[xy] for xy in p)+6*MU*hmax**2*factor/d**4)
    return len(cells),len(cache),max(upper)


if __name__=='__main__':
    print('same root square: partition cells evaluations common-reference-error-bound')
    results=[]
    for label,cells in [('root',dyadic_cells(1)),('dyadic-1',dyadic_cells(2)),
                        ('silver-1',silver_cells()),('dyadic-2',dyadic_cells(4))]:
        count,evaluations,upper=compare_partition(cells)
        results.append(upper)
        print(label,count,evaluations,f'{float(upper):.9f}')
    assert results[2]<results[1]<results[0]
