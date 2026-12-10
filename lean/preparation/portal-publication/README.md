# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Cooper–Du’s H-eigenvalue positivity question for reflected Steiner distance hypermatrices

## Original statement

    Let $T$ be a finite simple tree on $n\ge 3$ vertices and let $k\ge 4$ be even. Form $C_1$ from the order-$k$ Steiner distance hypermatrix $M$ of $T$ by applying the reflection through the all-ones line in its last slot. Must $\lambda>0$ for every real H-eigenpair $(x,\lambda)$ of $C_1$?

## Source or original work

    Joshua Cooper and Zhibin Du, Determinants of Steiner Distance Hypermatrices, arXiv:2505.10501v1 (2025). arXiv:2505.10501v1, §4, printed and PDF p. 10, the two questions in the last paragraph before References, following Proposition 4.5.

## Definitions and assumptions

    For an ordered tuple $(i_1,\ldots,i_k)$ of vertices, the corresponding entry of $M$ is the minimum number of edges of a connected subgraph of $T$ containing every tuple entry. Indices may repeat. Let $A=2J_n/n-I_n$, where $J_n$ is the all-ones matrix and $I_n$ is the identity. Thus $A$ is reflection through the line spanned by the all-ones vector. Apply it in the last slot of the multilinear form of $M$ to obtain $C_1(z_1,\ldots,z_k)=M(z_1,\ldots,z_{k-1},Az_k)$. An H-eigenpair consists of $\lambda\in\mathbb R$ and $x\in\mathbb R^n\setminus\{0\}$ such that, for every vertex $i$ with standard basis vector $e_i$,
    
    $$
    C_1(e_i,x,\ldots,x)=M(e_i,\underbrace{x,\ldots,x}_{k-2},Ax)=\lambda x_i^{k-1}.
    $$
