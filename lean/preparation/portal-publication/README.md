# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Uniform average mixing and parity collisions on paths

## Original statement

    Prove or refute Viren’s conjecture that for every integer $q\ge 3$, the path $P_{q-1}$ has uniform average mixing if and only if its Bohr frequencies have no parity collision.
    
    Write $N=q-1$ and let $A$ be the adjacency matrix of $P_N$, with $A_{jk}=1$ when $|j-k|=1$ and $A_{jk}=0$ otherwise. Take $U(t)=\exp(\mathrm{i}tA)$ for $t\in\mathbb R$. Uniform average mixing means that there exists a Borel probability measure $\mu$ on $\mathbb R$ such that
    $$\int_{\mathbb R}|U(t)_{jk}|^2\,d\mu(t)=\frac{1}{N}\qquad(1\le j,k\le N).$$
    The same measure must work for all ordered vertex pairs.
    
    The eigenvalues are $\theta_r=2\cos(r\pi/q)$ for $1\le r\le N$. For $1\le r<s\le N$, define the positive Bohr frequency $\Delta_{rs}=\theta_r-\theta_s$. A parity collision occurs if two pairs $1\le r<s\le N$ and $1\le u<v\le N$ satisfy
    $$\Delta_{rs}=\Delta_{uv}\quad\text{and}\quad s-r\not\equiv v-u\pmod{2}.$$

## Source or original work

    Shourya Viren, Uniform Average Mixing on Paths: Computer-Assisted Certificates and Classification up to 63 Vertices, December 2026. Conjecture One dot Five on page three and the first question in Section Seven on page twelve.

## Definitions and assumptions

    The modulus $q$ ranges over all natural numbers with $q\ge 3$. There is no restriction on the support of the time law.
