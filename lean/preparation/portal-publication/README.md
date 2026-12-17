# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Godsil and McKay’s local graph correction for Latin rectangles up to one fifth of the width

## Original statement

    Let $n$ be a positive integer and $k$ a nonnegative integer with $5k\le n$. Let $R$ be a labelled $k\times n$ Latin rectangle on $n$ symbols. Each row is a permutation of the symbols and the entries in each column are distinct. In its bipartite graph $G$, a column is adjacent to a symbol exactly when that symbol occurs in that column.
    
    Let $s$ and $h$ count undirected cycles of lengths four and six. For $m=2,3$, choose an ordered list of $m$ distinct columns $(c_i)$ and a list of $m$ distinct symbols $(d_i)$, with edges $(c_i,d_i)$ and $(c_{i+1},d_i)$ for all indices $i$ taken modulo $m$. Divide the count of these ordered pairs of lists by $2m$ to obtain $s$ or $h$, respectively. Additional edges are allowed.
    
    Let $b$ count unoriented copies of $K_{2,3}$ in $G$. Count pairs of ordered lists of distinct vertices, two columns and three symbols in one orientation and three columns and two symbols in the other. Require all six edges between the two lists. Divide the count for each orientation by $12$ and add the two quotients.
    
    Let $p(G,j)$ count sets of $j$ edges with distinct columns and distinct symbols. Thus $p(G,0)=1$ and $p(G,j)=0$ for $j>n$. The signed monic rook polynomial $P_G$ and the quantities used in the correction are given by the following formulas. The recurrence computes the power sums $w_r$ of its roots with multiplicity.
    
    $$
    \begin{aligned}
    a_j &= (-1)^j p(G,j),\qquad P_G(x)=\sum_{j=0}^{n}a_j x^{n-j},\\
    w_0 &= n,\\
    w_r &= -r a_r-\sum_{j=1}^{r-1} a_j w_{r-j}\qquad (r\ge 1),\\
    u_r &= \sum_{j=0}^{r}\binom{2r}{j}\frac{2r-2j+1}{2r-j+1}(k-1)^j,\\
    \epsilon_r&=n u_r-w_r .
    \end{aligned}
    $$
    
    Use the definition of $\Delta$ in Theorem 6.2 as corrected by hand in the author-hosted scan on printed page 39 (PDF page 21). That scan crosses out $+\epsilon_4^2/(32n^8)$. The resulting definition is
    
    $$
    \begin{aligned}
    \Delta={}&\frac{\epsilon_4}{4n^4}
     -\frac{(2k-3)\epsilon_4}{2n^5}+\frac{\epsilon_5}{5n^5}\\
    &+\frac{(6k^2-36k+25)\epsilon_4}{4n^6}
     -\frac{(k-2)\epsilon_5}{n^6}+\frac{\epsilon_6}{6n^6}\\
    &-\frac{(2k^3-44k^2+107k-45)\epsilon_4}{2n^7}
     +\frac{(2k^2-14k+13)\epsilon_5}{n^7}\\
    &-\frac{(2k-5)\epsilon_6}{2n^7}+\frac{\epsilon_7}{7n^7}.
    \end{aligned}
    $$
    
    Do there exist a real constant $C>0$ and a natural number $N$ such that for all such $n,k,R$ with $n\ge N$, the approximation $T$ of Theorem 6.3 satisfies the bound below?
    
    $$
    \begin{aligned}
    T &= \frac{s}{n^4}+\frac{2(2k-1)s}{n^5}
              +\frac{(10k^2-4k-11)s+h-4b}{n^6},\\[4pt]
    \bigl|\Delta-T\bigr| &\le C\left(\frac{k}{n}\right)^6.
    \end{aligned}
    $$

## Source or original work

    C. D. Godsil and B. D. McKay, Asymptotic Enumeration of Latin Rectangles, Journal of Combinatorial Theory, Series B 48 (1990), 19–44, DOI 10.1016/0095-8956(90)90128-M. Printed p. 42 (PDF page 24), Conjecture A, the clause extending the local graph correction in Theorem 6.3. Printed p. 39 (PDF page 21), Theorems 6.2 and 6.3. The author-hosted scan has a handwritten deletion of the squared epsilon-four term from the definition of Delta.

## Definitions and assumptions

    The same $C$ and $N$ apply to every eligible $n$, $k$, and rectangle $R$. The case $k=0$ is included. The polynomial for $u_r$ uses real arithmetic, in particular when $k-1=-1$.
