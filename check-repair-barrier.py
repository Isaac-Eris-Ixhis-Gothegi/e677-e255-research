from itertools import product, permutations
from fractions import Fraction

def check(elements, circ, name):
    M = list(product(elements, repeat=2))
    pairs = list(product(M, repeat=2))
    def op(y,x):
        return x[1], circ(y[0],x[0])
    gates = [set() for _ in range(4)]
    ok = 0
    for y,x in pairs:
        w=op(y,x); d=op(w,y); e=op(x,d); z=op(y,e)
        for seen,t in zip(gates, [(y,x),(w,y),(x,d),(y,e)]):
            seen.add(t)
        t=op(op(y,w),y)
        assert any(op(a,t)==x for a in M)
        assert z==(circ(x[0],y[1]),x[1])
        ok+=z==x
    assert all(len(g)==len(pairs) for g in gates)
    assert ok*len(elements)==len(pairs)
    print(name,len(M),ok,len(pairs),-(-(len(pairs)-ok)//4),Fraction(len(pairs)-ok,4*len(pairs)))

for k in [2,3,5,7]:
    check(list(range(k)),lambda a,b: (-a-b)%k,f"C{k}")
S=list(permutations(range(3)))
def mul(a,b):
    return tuple(a[i] for i in b)
def inv(a):
    return tuple(a.index(i) for i in range(3))
check(S,lambda a,b:mul(inv(a),inv(b)),"S3")
