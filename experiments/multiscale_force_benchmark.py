"""Exact-rational arithmetic experiment on square and 45-degree rhombic cells.

This is an anchor-force subproblem, not an Ammann–Beenker tiling generator
or a Lean-verified orbit certificate. No external dependencies.
"""
from fractions import Fraction as F
from math import isqrt

MU, P, D = F(1000), F(2), F(1, 4)
CLEARANCE = F(193, 20)  # 9.65: also valid for the guarded q-ball
SIDE, LIMIT, DEPTH = F(1, 4), F(52, 25), 5
SCALE = 10**19
CLO = F(isqrt(SCALE**2 // 2), SCALE)
CHI = CLO + F(1, SCALE)
assert CLO**2 <= F(1, 2) <= CHI**2


def sqrt_lower(x):
    return F(isqrt(x.numerator * SCALE**2 // x.denominator), SCALE)


def square_lower(lo, hi):
    return F(0) if lo <= 0 <= hi else min(lo**2, hi**2)


def coordinates(shape, s, t):
    # b=(10,0,0)+SIDE*((s-1/2)e+(t-1/2)f), q0=(0,0,2).
    x, y = SIDE * (s - F(1, 2)), SIDE * (t - F(1, 2))
    if shape == 'square':
        return (10+x, 10+x), (y, y)
    u, v = sorted((y*CLO, y*CHI))
    return (10+x+u, 10+x+v), (u, v)


def tide_upper(shape, s, t):
    x, y = coordinates(shape, s, t)
    # Equal masses and b perpendicular to q0: ||F||=MU*P/(||b||²+1)^(3/2).
    r2 = square_lower(*x) + square_lower(*y) + 1
    return MU * P / (r2 * sqrt_lower(r2))


def run(shape, method):
    cache = {}
    accepted = unresolved = nodes = 0
    accepted_area = F(0)
    factor = F(708, 1000) if shape == 'square' else F(924, 1000)
    assert factor**2 >= (F(1, 2) if shape == 'square' else (1+CHI)/2)
    def evaluate(s, t):
        if (s, t) not in cache:
            cache[s, t] = tide_upper(shape, s, t)
        return cache[s, t]
    def visit(s, t, w, depth, inherited=None):
        nonlocal accepted, unresolved, nodes, accepted_area
        nodes += 1
        h = SIDE*w
        if method == 'center':
            bound = evaluate(s+w/2, t+w/2) + 6*MU*P*factor*h/CLEARANCE**4
        elif method == 'geometry':
            # Special symmetric model: x is positive and affine.
            xlo = min(coordinates(shape, s+i*w, t+j*w)[0][0]
                      for i in (0,1) for j in (0,1))
            r2 = xlo**2+1
            bound = MU*P/(r2*sqrt_lower(r2))
        else:
            bound = max(evaluate(s+i*w, t+j*w) for i in (0,1) for j in (0,1))
            bound += 3*MU*h**2/CLEARANCE**4
        if inherited is not None:
            bound = min(bound, inherited)
        if bound < LIMIT:
            accepted += 1
            accepted_area += w*w
        elif depth == DEPTH:
            unresolved += 1
        else:
            half = w/2
            for i in (0,1):
                for j in (0,1):
                    visit(s+i*half, t+j*half, half, depth+1, bound)
    visit(F(0), F(0), F(1), 0)
    return nodes, len(cache), accepted, unresolved, accepted_area


if __name__ == '__main__':
    # x >= 10-SIDE*(1+CHI)/2 on both root cells. Each body moves
    # by at most D/2 in the guarded relative-position ball.
    assert 10-SIDE*(1+CHI)/2-D/2 >= CLEARANCE
    # Choose R so the R059 angular threshold for A0 equals LIMIT.
    T, V0, H0, RHO, MUTUAL = F(1,100), F(20), F(40), F(7,4), F(8)
    Q = P+D
    E = LIMIT+2*MU*D/CLEARANCE**3
    B = MUTUAL/RHO**2+E
    R = (H0-Q*E*T)/(V0+B*T)
    assert R > 0 and RHO+D == P and (V0+B*T)*T < D
    print('Anchor threshold:', LIMIT, 'conditional R059 radius:', float(R))
    print('shape method nodes evaluations accepted unresolved area_fraction')
    for shape in ('square', 'rhombus'):
        for method in ('center', 'vertices', 'geometry'):
            print(shape, method, *run(shape, method))
