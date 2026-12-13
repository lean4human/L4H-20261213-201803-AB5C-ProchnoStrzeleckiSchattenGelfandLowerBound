# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Prochno–Strzelecki Conjecture on Gelfand Numbers of Schatten Class Embeddings

## Original statement

    Does there exist an absolute constant $0<c<1$ such that, for every pair of exponents $0<p\le 1$ and $2\le q\le\infty$, there is a constant $K_{p,q}>0$ depending only on $p$ and $q$ for which the identity embedding satisfies the following bound for every positive integer $N$ and every integer $1\le n\le (1-c)N^2$?
    
    $$
    c_n(S_p^N\hookrightarrow S_q^N)
    \ge K_{p,q}\left(\min\left\{1,\frac{N}{n}\right\}\right)^{1/p-1/2}.
    $$

## Source or original work

    Joscha Prochno and Michał Strzelecki, Approximation, Gelfand, and Kolmogorov numbers of Schatten class embeddings, March 2021 preprint. Page ten, subsection one point three, Conjecture one point four.

## Definitions and assumptions

    Let $S_r^N$ be the space of real $N\times N$ matrices with the unnormalized Schatten gauge. For finite $r>0$, set $\|A\|_{S_r}=(\sum_{j=1}^N\sigma_j(A)^r)^{1/r}$, where $\sigma_j(A)$ are the singular values of $A$. At $r=\infty$, use the Euclidean operator norm.
    
    The Gelfand number of the identity embedding is
    
    $$
    c_n(S_p^N\hookrightarrow S_q^N)
    =\inf_{\substack{F\le\mathbb R^{N\times N}\\ \operatorname{codim}_{\mathbb R}F<n}}
    \ \sup_{\substack{A\in F\\ \|A\|_{S_p}\le 1}}\|A\|_{S_q}.
    $$
    
    Here $F$ ranges over real linear subspaces, with codimension in the matrix space.
    
    The paper uses the fixed universal cutoff constant $c_0$ cited in subsection one point two. Choosing that constant as the cutoff gives the existential formulation. Conversely, an estimate at any absolute cutoff extends to the paper's cutoff. On the paper's index range, Proposition three point two at $p=1$ and the gauge comparison $\|A\|_{S_p}\le N^{1/p-1}\|A\|_{S_1}$ give a lower bound by a positive constant times $N^{1/2-1/p}$ uniformly in $N$ and $n$. For the extra indices $n>(1-c)N^2$, the conjectured expression $\left(\min\{1,N/n\}\right)^{1/p-1/2}$ is at most $(1-c)^{-(1/p-1/2)}N^{1/2-1/p}$.
