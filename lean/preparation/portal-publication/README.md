# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sharp lower endpoint for winding-current kurtosis in Ptaszyński’s unidirectional cycle

## Original statement

    Consider an $N$-state unidirectional Markov cycle with $N\ge 2$. Let $k_i>0$ be the rate of the transition from state $i$ to its successor modulo $N$. Write $R_j=\sum_{i=0}^{N-1}(k_i^{-1})^j$. The winding-current kurtosis in Eq. (4) is the ratio of the fourth and second scaled current cumulants. By the Appendix formulas it is
    $$
    \mathcal K(k)=\frac{15R_2^2}{R_1^4}-\frac{20R_3}{R_1^3}
    +\frac{6R_4}{R_1^2R_2}.
    $$
    
    Prove that $C=-(1+\sqrt5)/10$, the lower endpoint in Eq. (22), satisfies $\mathcal K(k)>C$ for every such finite cycle and every strictly positive rate vector. Show that $C$ is the infimum when $N$ and the rates vary together. The finite-cycle inequality rules out attainment. In Eq. (77) and Appendix Eq. (A.16), the proposed limit is approached by the family $(A/N,1,\ldots,1)$ with $A=(3-\sqrt5)/2$ as $N\to\infty$.

## Source or original work

    Krzysztof Ptaszyński, Bounds on skewness and kurtosis of steady state currents, arXiv:2204.08421v4 (2022), Phys. Rev. E 106, 024119, DOI 10.1103/PhysRevE.106.024119.

## Definitions and assumptions

    A finite unidirectional Markov cycle has $N\ge 2$ states, one allowed forward transition per state as in Eq. (75), and strictly positive forward rates. The lower endpoint ranges over all such state counts and rates. The Lean expression uses the inverse-rate sums obtained by substituting (A.7)–(A.10) into the ratio of (A.4) to (A.2).
