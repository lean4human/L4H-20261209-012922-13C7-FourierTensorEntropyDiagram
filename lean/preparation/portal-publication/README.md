# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Abdelkhalek et al.’s Conjecture V.7 on Fourier tensor products and entropy diagrams

## Original statement

    Let $d_1,d_2\ge 2$ be integers and write $d=d_1d_2$. For each $n$, let $F_n$ be the normalized cyclic Fourier matrix with entries
    
    $$
    (F_n)_{jk}=n^{-1/2}\exp(2\pi i\,jk/n),\qquad 0\le j,k<n.
    $$
    
    For a unitary overlap matrix $U$, define its full entropy diagram at the fixed orders $\alpha,\beta$ by
    
    $$
    D_{\alpha,\beta}(U)=\{(H_\alpha(p_X^\rho),H_\beta(p_Y^\rho)):\rho\succeq 0,\ \operatorname{tr}\rho=1\},
    $$
    
    where $p_X^\rho(j)=\rho_{jj}$ and $p_Y^\rho(k)=(U^*\rho U)_{kk}$. Is it true for every such factorization and every $\alpha,\beta\in[1/2,\infty]$ that
    
    $$
    D_{\alpha,\beta}(F_d)=D_{\alpha,\beta}(F_{d_1}\otimes F_{d_2})?
    $$

## Source or original work

    Kais Abdelkhalek, René Schwonnek, Hans Maassen, Fabian Furrer, Jörg Duhme, Philippe Raynal, Berthold-Georg Englert, Reinhard F. Werner, “Optimality of entropic uncertainty relations,” arXiv:1509.00398v1 (2015). §V.E, p. 20, Conjecture V.7 (Decomposition of the Fourier matrix). The full diagram is described in §I, p. 3. Equations (6), (7) and (9) in §II give the entropies, entropy pair and Fourier matrix.

## Definitions and assumptions

    Both bases are orthonormal, with $U_{jk}=\langle x_j\mid y_k\rangle$. The tensor is the usual Kronecker product, indexed by pairs. Each diagram ranges over all complex density matrices of dimension $d$, including mixed states. The orders are held fixed while comparing the two diagrams.
    
    Use base-two logarithms. For finite $\gamma\ne1$, set $H_\gamma(p)=\log_2(\sum_j p_j^\gamma)/(1-\gamma)$. At order one set $H_1(p)=-\sum_j p_j\log_2 p_j$ with $0\log_2 0=0$. At order infinity set $H_\infty(p)=-\log_2\max_j p_j$.
