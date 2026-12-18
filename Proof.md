# Why the maximizing graph is unique

Fix $n\ge3$ vertices and write $D=n-1$. All graphs are finite, simple and undirected. For the proof, divide the sixth Sombor index by the positive constant $\pi$. Each unordered edge with endpoint degrees $a,b$ now contributes

$$
F(a,b)=\left(\frac{a^2-b^2}{\sqrt{2}+2\sqrt{a^2+b^2}}\right)^2.
$$

Put $Q(x)=F(x,D)$, $g(x)=xQ(x)$ and $h(x)=(n-x)g(x)$. In the graph built from $j$ hubs joined to everything, the other $n-j$ vertices have degree $j$ and are pairwise nonadjacent. The edges between hubs contribute zero. The normalized score is therefore $h(j)$, and the graph is connected for $1\le j<n$. In particular $h(1)>0$.

## 1. Bound the contribution of an edge

For $0\le a\le b\le D$ we claim

$$
F(a,b)+F(b,D)\le F(a,D).
$$

Write $s=a^2+b^2$, $p=b^2-a^2$, $q=D^2-b^2$ and $L(t)=(\sqrt{2}+2\sqrt t)^2$. Because $0\le p\le s$ and $L(t)/t$ decreases on $t>0$,

$$
pL(s+q)\le(p+q)L(s).
$$

Indeed $p(s+q)\le(p+q)s$, and when $s=0$ the displayed bound is immediate. Using that $L$ increases, we obtain

$$
\frac{p^2}{L(s)}+\frac{q^2}{L(s+p+q)}
\le \frac{p(p+q)+q^2}{L(s+q)}
\le \frac{(p+q)^2}{L(s+q)}.
$$

This proves the claim. It also shows that $Q$ is strictly decreasing on $[0,D]$, since $F(a,b)>0$ when $a<b$.

## 2. Convert the edge sum into a cut bound

Orient each unequal-degree edge toward its lower-degree endpoint. Give equal-degree edges zero flow in both directions. Let $c_v$ be incoming flow minus outgoing flow. Write $P=\{v:c_v>0\}$, $k=n-|P|$ and let $S$ denote the normalized index. The edge bound gives

$$
S\le\sum_v c_vQ(d_v)\le\sum_{v\in P}g(c_v).
$$

The last step discards nonpositive terms and uses $c_v\le d_v$. Edges inside $P$ cancel from its total flow, so

$$
\sum_{v\in P} c_v\le k(n-k).
$$

If $P$ is empty then $S=0$. Otherwise $1\le k<n$ since the total flow over the graph is zero.

## 3. Use a single supporting line

For $0<x<D$ and $r=\sqrt{x^2+D^2}$, differentiation gives

$$
g'(x)=Q(x)\left(1-\frac{4x^2}{D^2-x^2}
-\frac{4x^2}{r(\sqrt{2}+2r)}\right).
$$

The bracket decreases. For its last fraction, write $x^2/[r(\sqrt{2}+2r)]=(1-D^2/r^2)/(2+\sqrt{2}/r)$. Both the bracket and $Q$ are decreasing wherever the derivative is positive. The mean value theorem on two adjacent intervals therefore gives, for $0\le x<y<z\le D$ with $g(z)>g(y)$,

$$
\frac{g(z)-g(y)}{z-y}\le\frac{g(y)-g(x)}{y-x}.
$$

Let $M$ be the maximum of $h(j)$ over integers $1\le j<n$. Consider the last step $d=g(k)-g(k-1)$.

* If $d>0$, then $g(c)\le g(k)+d(c-k)$ for every integer $0\le c\le D$. For $c<k-1$ apply the slope inequality to $c,k-1,k$. For $c>k$ apply it to $k-1,k,c$ when $g(c)>g(k)$. All other cases are immediate. Summing this line and using the cut bound gives $S\le(n-k)g(k)\le M$. Equality requires $h(k)=M$ and a saturated cut because $d>0$.
* If $d\le0$, no later $g(c)$ can exceed $g(k)$ by the slope inequality. Each $g(c)$ is bounded by some $g(i)$ with $0\le i<k$. For positive $g(i)$ we have $(n-k)g(i)<(n-i)g(i)\le M$. Zero values also give a strict bound since $M>0$. Hence $S<M$.

## 4. Recover every edge at equality

Suppose $S=M$. The saturated cut forces all possible crossing edges to exist and point into $P$. The second inequality of Section 2 is tight, so strict decrease of $Q$ forces $c_v=d_v$ for every $v\in P$. All incident edges must contribute $+1$ at such a vertex. Thus $P$ is independent.

A maximizing integer $k$ has $k\le n-k$, since otherwise $n-k$ would preserve the factor $k(n-k)$ and increase $Q$. Every vertex outside $P$ sends $n-k$ units into $P$ and can receive at most $k-1$ units. Its balance is strictly negative. Equality in the discarded terms of Section 2 now forces $Q(d_v)=0$, hence $d_v=D$. The outside vertices are precisely the universal hubs.

## 5. Exclude a tie in the number of hubs

Suppose integers $i<j$ both attain $M$. If $i<y<j$ is an integer, then $g(y)\le M/(n-y)<g(j)$. The slope inequality puts $g(y)$ on or above the chord joining $(i,g(i))$ to $(j,g(j))$. Both endpoints lie on the strictly convex curve $M/(n-x)$, so the chord lies strictly above $M/(n-y)$. This is impossible.

It remains to rule out $j=i+1$. The endpoints have positive scores, so $j<D$. Put $x=\sqrt{2(D^2+i^2)}$ and $y=\sqrt{2(D^2+j^2)}$. After squaring the denominators in $F$, equality would make $q=(1+y)^2/(1+x)^2$ rational. Here $1<x<y$ and $q>1$. Expansion shows $c=y-qx$ is rational because $x^2,y^2$ are integers. If $c=0$, substituting $y=qx$ gives $(q-1)(qx^2-1)=0$, impossible. Otherwise

$$
x=\frac{y^2-q^2x^2-c^2}{2qc}
$$

is rational, and so is $y$. Rational square roots of integers are integers. Both $x$ and $y$ must be even, so $D^2+i^2$ and $D^2+j^2$ must both be even. Consecutive integers $i,j$ have opposite parity, a contradiction.

Thus there is exactly one maximizing hub count. Any two maximizing graphs are isomorphic by matching their hubs and their non-hubs separately. Restoring the factor $\pi$ gives the formula in the README.
