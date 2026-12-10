"""Finite rhomb-triangle silver-ratio covers and a force-only bracket.
Exact Q(sqrt(2)) geometry, outward rational intervals for force values.
No external dependencies. No orbital or infinite matching-rule claim.
"""
from dataclasses import dataclass
from fractions import Fraction as F
from math import isqrt


@dataclass(frozen=True)
class Q:
    a: F = F(0)
    b: F = F(0)

    def __post_init__(self):
        object.__setattr__(self, 'a', F(self.a))
        object.__setattr__(self, 'b', F(self.b))

    @staticmethod
    def of(x):
        return x if isinstance(x, Q) else Q(x)

    def __add__(self, other):
        y = Q.of(other)
        return Q(self.a+y.a, self.b+y.b)

    __radd__ = __add__

    def __neg__(self):
        return Q(-self.a, -self.b)

    def __sub__(self, other):
        return self+-Q.of(other)

    def __rsub__(self, other):
        return Q.of(other)+-self

    def __mul__(self, other):
        y = Q.of(other)
        return Q(self.a*y.a+2*self.b*y.b, self.a*y.b+self.b*y.a)

    __rmul__ = __mul__

    def sign(self):
        a, b = self.a, self.b
        if a >= 0 and b >= 0:
            return int(a > 0 or b > 0)
        if a <= 0 and b <= 0:
            return -int(a < 0 or b < 0)
        v = a*a-2*b*b
        return ((v > 0)-(v < 0)) * (1 if a > 0 else -1)

    def __lt__(self, other):
        return (self-Q.of(other)).sign() < 0


ZERO, ONE, SQ2 = Q(), Q(1), Q(0, 1)
LAMBDA, SHRINK = ONE+SQ2, SQ2-ONE
ORIGIN = (ZERO, ZERO)
U = Q(0, F(1, 2))
DIR = [(ONE,ZERO),(U,U),(ZERO,ONE),(-U,U),
       (-ONE,ZERO),(-U,-U),(ZERO,-ONE),(U,-U)]


def add(a,b): return (a[0]+b[0], a[1]+b[1])
def sub(a,b): return (a[0]-b[0], a[1]-b[1])
def mul(s,a): return (s*a[0], s*a[1])
def cross(a,b): return a[0]*b[1]-a[1]*b[0]
def dot(a,b): return a[0]*b[0]+a[1]*b[1]
def area2(poly): return sum((cross(a,b) for a,b in zip(poly,poly[1:]+poly[:1])),ZERO)
def rotate(a,k):
    c,s=DIR[k%8]
    return (c*a[0]-s*a[1],s*a[0]+c*a[1])


def point(coeff):
    p=ORIGIN
    for i,c in enumerate(coeff):
        p=add(p,mul(c,DIR[i]))
    return p


# Three oriented prototiles. The two half-squares have the same
# polygon but distinct substitution types. Coordinates below are
# in the eight-direction basis, with child side one and parent
# side lambda. Reference: Stampfli, Geometry in color (2022),
# https://geometricolor.wordpress.com/2022/05/01/generating-quasiperiodic-tilings-and-fractals-vi-the-ammann-beenker-tiling/
SHAPE={'D':[(),(1,),(1,1),(0,1)],
       'R':[(),(1,),(1,0,1)],'L':[(),(1,),(1,0,1)]}
RULE={'D':[('D',0,()),('D',0,(1,1,1,-1)),('D',6,(1,1,1)),
           ('R',3,(1,1,0,-1)),('R',7,(1,1,1)),
           ('L',0,(0,1)),('L',4,(2,1,1,-1))],
      'R':[('D',0,()),('D',2,(1,1,0,-1)),('L',0,(0,1)),
           ('R',3,(1,1,0,-1)),('R',5,(1,2,1))],
      'L':[('D',7,(0,1)),('D',1,(1,1)),('L',3,(0,1,0,-1)),
           ('R',0,(0,1)),('L',5,(1,2))]}


def polygon(tile):
    kind,o,k,h=tile
    return [add(o,mul(h,rotate(point(c),k))) for c in SHAPE[kind]]


def children(tile):
    kind,o,k,h=tile
    size=h*SHRINK
    return [(t,add(o,mul(size,rotate(point(p),k))),(k+j)%8,size)
            for t,j,p in RULE[kind]]


def separated(p,q):
    for a,b in zip(p,p[1:]+p[:1]):
        axis=sub(b,a)
        pp=[cross(axis,x) for x in p]
        qq=[cross(axis,x) for x in q]
        if not min(qq)<max(pp) or not min(pp)<max(qq):
            return True
    return False


def verify_partition(parent,tiles):
    polys=[polygon(t) for t in tiles]
    for p in polys:
        assert ZERO<area2(p)
        for a,b,c in zip(p,p[1:]+p[:1],p[2:]+p[:2]):
            assert ZERO<cross(sub(b,a),sub(c,b))
        for a,b in zip(parent,parent[1:]+parent[:1]):
            assert all(not cross(sub(b,a),sub(x,a))<ZERO for x in p)
    for i,p in enumerate(polys):
        for q in polys[:i]:
            assert separated(p,q) or separated(q,p)
    assert sum(map(area2,polys),ZERO)==area2(parent)


# Closed coverage follows from containment, disjoint interiors, and
# equal area: a missing point has a relatively open positive-area
# neighborhood in the convex parent. Similarity transports the checks
# to every occurrence. T-junctions are allowed; matching rules are not
# required by the numerical enclosure theorem.
def initial_cover():
    for kind in RULE:
        tile=(kind,ORIGIN,0,LAMBDA)
        verify_partition(polygon(tile),children(tile))
    root=[('R',ORIGIN,0,ONE),('L',(ONE,ONE),4,ONE)]
    verify_partition([ORIGIN,(ONE,ZERO),(ONE,ONE),(ZERO,ONE)],root)
    return root


SCALE=10**30


def root_lo(x):
    assert x>=0
    return F(isqrt(x.numerator*SCALE**2//x.denominator),SCALE)


def root_hi(x): return root_lo(x)+F(1,SCALE)


def interval(x):
    lo,hi=root_lo(F(2)),root_hi(F(2))
    p,q=x.a+x.b*lo,x.a+x.b*hi
    return min(p,q),max(p,q)


def square_interval(l,u):
    return (F(0) if l<=0<=u else min(l*l,u*u),max(l*l,u*u))


# Equal masses, q=(1,0,0), mu_s=1, reference b=(0,d+1/2,0).
# The unit square is delta=(0,x-1/2,y-1/2), so both body paths
# and the pair segments have clearance d.  Tide magnitude is
# (|b+delta|^2+1/4)^(-3/2), direction fixed along -q.
D=F(37500)


def inverse_power(l,u):
    return 1/(u*root_hi(u)),1/(l*root_lo(l))


REF=inverse_power((D+F(1,2))**2+F(1,4),(D+F(1,2))**2+F(1,4))


def residual(v):
    x,y=v
    xl,xu=interval(x)
    yl,yu=interval(y)
    a,b=square_interval(yl-F(1,2),yu-F(1,2))
    fl,fu=inverse_power((D+xl)**2+a+F(1,4),(D+xu)**2+b+F(1,4))
    return square_abs_interval(fl-REF[1],fu-REF[0])


def square_abs_interval(l,u):
    return (F(0) if l<=0<=u else min(abs(l),abs(u)),max(abs(l),abs(u)))


def max_pair(xs): return max(x[0] for x in xs),max(x[1] for x in xs)


def run(levels=4):
    tiles=initial_cover()
    cache={}
    # The exact supremum occurs either at minimum radius (midpoint
    # of left edge) or at maximum radius (right corners), by monotonicity.
    exact=max_pair([residual((ZERO,Q(F(1,2)))),residual((ONE,ZERO))])
    epslo,epshi=root_lo(F(1,2)),root_hi(F(1,2))
    base_lo,base_hi=6*epslo/D**4,6*epshi/D**4
    independent_lo=4*epslo/D**3
    print('level cells vertices lower/R109 upper/R109 improvement_vs_independent_at_least')
    best_lo,best_hi=F(0),base_hi
    for k in range(levels+1):
        local=[]; used=set()
        for tile in tiles:
            kind,_,_,h=tile
            pts=polygon(tile)
            used.update(pts)
            for p in pts:
                if p not in cache: cache[p]=residual(p)
            hl,hu=max_pair([cache[p] for p in pts])
            # Split the rhombus along its short diagonal for the
            # circumradius bound. Use the same safe d for every cell.
            hhi=interval(h)[1]
            factor=1/(2+root_lo(F(2))) if kind=='D' else F(1,2)
            local.append((hl,hu+6*hhi*hhi*factor/D**4))
        lo,hi=max_pair(local)
        best_lo=max(best_lo,lo)
        best_hi=min(best_hi,hi)
        assert best_lo<=exact[0]<=exact[1]<=best_hi
        print(k,len(tiles),len(used),f'{float(best_lo/base_hi):.9f}',
              f'{float(best_hi/base_lo):.9f}',f'{float(independent_lo/best_hi):.1f}')
        if k<levels:
            tiles=[child for t in tiles for child in children(t)]
    print('analytic supremum/R109:',float(exact[0]/base_hi),float(exact[1]/base_lo))
    assert best_hi<base_lo
    return best_lo,best_hi


if __name__=='__main__':
    run()
