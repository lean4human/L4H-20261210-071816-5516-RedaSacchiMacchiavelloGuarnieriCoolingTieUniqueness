# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Reda–Sacchi–Macchiavello–Guarnieri conjecture on the unique global versus equal-parallel cooling tie

## Original statement

    For integers $L\ge K\ge 1$ and $0<p<\tfrac12$, let $\tau(p)=\operatorname{diag}(1-p,p)$ and let the initial state of $L$ identical thermal qubits be $\rho_L(p)=\tau(p)^{\otimes L}$. Define $p^\star(L,K;p)$ as the infimum of the real numbers $g$ for which a unitary $U$ on the full $L$-qubit register makes every one of the first $K$ qubits of $U\rho_L(p)U^\dagger$ have the reduced density matrix $\operatorname{diag}(1-g,g)$.
    
    For $M$ targets among $N$ qubits, the global optimum is $p_{\mathrm{glob}}(N,M;p)=p^\star(N,M;p)$. The equal-parallel benchmark uses $M$ disjoint groups of $n=\lfloor N/M\rfloor$ qubits, each optimally cooling one target, with the remaining $N-Mn$ qubits unused. Thus $p_{\mathrm{par}}(N,M;p)=p^\star(n,1;p)$.
    
    Prove that for every pair of natural numbers $N,M$ with $M\ge 2$, $N\ge M+2$ and $(N,M)\ne(6,2)$, and every $0<p<\tfrac12$,
    $$
    p_{\mathrm{glob}}(N,M;p)<p_{\mathrm{par}}(N,M;p).
    $$
    The paper establishes the exceptional equality $p_{\mathrm{glob}}(6,2;p)=p_{\mathrm{par}}(6,2;p)=3p^2-2p^3$ in Eq. (92).

## Source or original work

    Mattia Reda, Massimiliano Sacchi, Chiara Macchiavello and Giacomo Guarnieri, Optimal Dynamic Cooling of Multiple Qubits, arXiv:2607.23641v1 (26 July 2026), DOI 10.48550/arXiv.2607.23641. §IX, p. 10, right column, immediately after Eq. (92) (“the uniqueness of this tie remains a conjecture”). The equal-parallel benchmark is defined by Eqs. (88)–(89), and Eqs. (90)–(92) give the established inequality, strict window and exceptional equality.

## Definitions and assumptions

    All qubits are identical and initially independent, with the same positive-temperature excited-state probability $p$ (the paper writes $P_1$). The admissible transformations are arbitrary complex unitaries on the respective full registers. The first $K$ target marginals must be identical and diagonal in the local energy basis. The comparison is restricted to equal-sized parallel groups. The nontrivial regime is $M\ge 2$, $N\ge M+2$, $0<p<\tfrac12$, with $(6,2)$ excluded from the strict inequality.
