# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The complex PPT-squared conjecture

## Original statement

    For every positive integer $n$ and every complex-linear PPT map $\Phi\colon M_n(\mathbb C)\to M_n(\mathbb C)$, the composite $\Phi\circ\Phi$ is entanglement breaking over $\mathbb C$.

## Source or original work

    Giulio Chiribella, Kenneth R. Davidson, Vern I. Paulsen, and Mizanur Rahaman, Positive Maps and Entanglement in Real Hilbert Spaces. See Conjecture Nine dot Five in Section Nine, subsection Two, on page twenty-three of the May 2023 version. The preceding paragraph credits Matthias Christandl with posing the conjecture in 2012.

## Definitions and assumptions

    Write $M_n(\mathbb C)$ for the full algebra of complex matrices of size $n$ and $X\succeq 0$ for Hermitian positive semidefiniteness. Let $\mathrm{id}_r$ be the identity map on $M_r(\mathbb C)$. Complete positivity of $\Phi$ means that for every integer $r\ge 1$ and every $P\succeq 0$ in $M_n(\mathbb C)\otimes M_r(\mathbb C)$, one has $(\Phi\otimes\mathrm{id}_r)(P)\succeq 0$.
    
    Let $E_{ij}$ be the standard matrix units, let $C_\Phi=\sum_{i,j=1}^{n}E_{ij}\otimes\Phi(E_{ij})$ be the Choi matrix, and let $T$ be ordinary matrix transposition. The map $\Phi$ is PPT if it is completely positive and $(T\otimes\mathrm{id}_n)(C_\Phi)\succeq 0$.
    
    A complex-linear map $\Psi\colon M_n(\mathbb C)\to M_n(\mathbb C)$ is entanglement breaking over $\mathbb C$ if for every integer $r\ge 1$ and every $P\succeq 0$ in $M_n(\mathbb C)\otimes M_r(\mathbb C)$, the matrix $(\Psi\otimes\mathrm{id}_r)(P)$ is complex separable. Explicitly, for each such $r$ and $P$ there exist a nonnegative integer $k$ and positive semidefinite matrices $A_j\in M_n(\mathbb C)$ and $B_j\in M_r(\mathbb C)$ for $1\le j\le k$ with
    $$
    (\Psi\otimes\mathrm{id}_r)(P)=\sum_{j=1}^{k} A_j\otimes B_j .
    $$
    The empty sum represents the zero matrix.
    
    The PPT condition is the only hypothesis on the complex-linear map in the conjecture. The test matrices range over the entire positive semidefinite cone.
