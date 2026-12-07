# A repair barrier for the separated-color E677 construction

**Status:** proved for the stated family by the argument below; not yet Lean-checked. This does not prove or refute unrestricted finite E677 ⇒ E255.

Let $A$ be a nonempty finite set with an operation $\circ$, bijective left translations, and $(p\circ x)\circ p=x$. Then right translation by $p$ inverts left translation by $p$. On $M=A^2$, define
$$
(p,q)*(u,v)=(v,p\circ u).
$$
Write $k=|A|$. The right-column image at $(u,v)$ is the slice with first coordinate $v$. This construction satisfies the weaker condition $x\in M*((L_y^2x)*y)$ for every pair: $(L_y^2x)*y=(q,u)$ for $x=(u,v),y=(p,q)$. But the right side of E677 is $(u\circ q,v)$, so exactly $1/k$ of pairs satisfy E677.

## Edit-distance theorem

Any binary operation on the same $M$ satisfying E677 must differ from $*$ in at least
$$
\left\lceil (1-1/k)|M|^2/4\right\rceil
$$
ordered table cells. The edited operation need not preserve the coordinates.

Run the four gates of the E677 term on the reference table:
$$
w=y*x,\quad d=w*y,\quad e=x*d,\quad f=y*e.
$$
As $(y,x)$ ranges over $M^2$, each operand pair $(y,x),(w,y),(x,d),(y,e)$ is a bijective reindexing of $M^2$. The second uses left bijectivity. For the third, hold $x=(u,v)$ fixed and note that $d=(q,v\circ p)$ varies bijectively with $y$. For the fourth, hold $y$ fixed and note that $e=(v\circ p,u\circ q)$ varies bijectively with $x$.

If a reference failure becomes a success, some reference gate pair lies in an edited cell: otherwise the four outputs are unchanged inductively. Consequently $h$ edited cells repair at most $4h$ failing ordered pairs. Count the reference failures to finish.

This first-change argument works for other identities with controlled multiplicity of their gate operand maps. Bijectivity must be proved, not presumed. A repair barrier is not a counterexample to the conjecture: the reference table fails E677.

## Reproduction

Run [the Python checker](check-repair-barrier.py) with Python 3. It checks the fraction, the four reindexings and weak transport on cyclic groups and on the nonabelian group $S_3$, using $a\circ b=a^{-1}b^{-1}$. At order 36, the bound is 270 edited cells out of 1296.

Background: [Equational Theories Project, Equation 677](https://teorth.github.io/equational_theories/blueprint/677-chapter.html).
