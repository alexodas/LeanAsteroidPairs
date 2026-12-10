"""Equal-tolerance comparison on the controlled square in recursive_octagonal_precision.
Exact rational comparison of outward intervals; no runtime superiority claim.
Both adaptive methods split the cell with largest certified upper bound.
"""
from fractions import Fraction as F
from heapq import heappush, heappop
from recursive_octagonal_precision import (
    Q, ZERO, ONE, D, initial_cover, children, polygon, interval,
    residual, root_lo, root_hi, max_pair, add,
)


def square_vertices(cell):
    p, h = cell
    return [p, add(p, (h, ZERO)), add(p, (h, h)), add(p, (ZERO, h))]


def square_children(cell):
    p, h = cell
    r = h * F(1, 2)
    return [(add(p, (i*r, j*r)), r) for i in range(2) for j in range(2)]


def enclosure(cell, kind, cache):
    if kind == 'silver':
        pts = polygon(cell)
        h = cell[3]
        factor = 1/(2+root_lo(F(2))) if cell[0] == 'D' else F(1, 2)
    else:
        pts = square_vertices(cell)
        h = cell[1]
        factor = F(1, 2)
    for p in pts:
        if p not in cache:
            cache[p] = residual(p)
    lo, hi = max_pair([cache[p] for p in pts])
    return lo, hi+6*interval(h)[1]**2*factor/D**4


def run(kind, targets=(F(1,100), F(1,1000), F(1,10000), F(1,100000))):
    epslo, epshi = root_lo(F(1,2)), root_hi(F(1,2))
    blo, bhi = 6*epslo/D**4, 6*epshi/D**4
    exact = max_pair([residual((ZERO,Q(F(1,2)))), residual((ONE,ZERO))])
    start = initial_cover() if kind == 'silver' else [((ZERO,ZERO),ONE)]
    split = children if kind == 'silver' else square_children
    cache, heap = {}, []
    lower, serial, refinements = F(0), 0, 0

    def insert(cell, depth, parent_upper):
        nonlocal lower, serial
        lo, hi = enclosure(cell,kind,cache)
        lower = max(lower,lo)
        # Inherit the parent's bound because the child is a subset.
        hi = min(parent_upper,hi)
        heappush(heap,(-hi,serial,depth,cell))
        serial += 1

    for cell in start:
        insert(cell,0,bhi)
    for target in targets:
        while -heap[0][0]-lower > target*blo:
            upper,_,depth,cell = heappop(heap)
            for child in split(cell):
                insert(child,depth+1,-upper)
            refinements += 1
            assert refinements < 100000
        upper = -heap[0][0]
        assert lower <= exact[0] <= exact[1] <= upper
        print(kind, str(target), refinements, len(heap), len(cache),
              max(item[2] for item in heap),
              f'{float((upper-lower)/blo):.9g}', f'{float(upper/blo):.9f}')


if __name__ == '__main__':
    print('method target/B refinements active_cells unique_evaluations max_depth width/B upper/B')
    run('silver')
    run('dyadic')
