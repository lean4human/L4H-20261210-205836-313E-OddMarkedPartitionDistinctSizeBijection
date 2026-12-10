# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    A distinct-size-preserving bijection for marked odd partitions

## Original statement

    For every $n,k\in\mathbb{Z}_{\ge 0}$, construct a bijection between the following sets and give its inverse.
    
    $$
    \bigl\{\lambda\in\mathrm{PDO}\bigm| |\lambda|=2n,\ \operatorname{div}(\lambda)=k\bigr\}
    \longleftrightarrow
    \bigl\{(\mu,\nu)\in\mathrm{PDO}^2\bigm|
    |\mu|+|\nu|=n,\ \operatorname{div}(\mu)+\operatorname{div}(\nu)=k\bigr\}.
    $$
    
    The pairs are ordered. A size that occurs in both components contributes one to each component’s count. Empty components are allowed. At $n=k=0$ the empty partition corresponds to the ordered pair of empty partitions.
    
    This is the coefficientwise bijection requested for equation (6.1).
    
    $$
    U_2\!\left(\sum_{\lambda\in\mathrm{PDO}}x^{\operatorname{div}(\lambda)}q^{|\lambda|}\right)
    =\left(\sum_{\lambda\in\mathrm{PDO}}x^{\operatorname{div}(\lambda)}q^{|\lambda|}\right)^2.
    $$

## Source or original work

    Shane Chern, Dennis Eichhorn, Shishuo Fu, and James A. Sellers, Convolutive sequences, III: A bijective approach to the 2-convolutivity of the PDO function and beyond, arXiv:2611.39282v1 (29 November 2026). §6, first question, equation (6.1), p. 20.

## Definitions and assumptions

    $\mathrm{PDO}$ is the set of partitions into positive odd parts with exactly one marked occurrence of each part size present. A size of multiplicity $m>0$ has $m$ possible positions for its mark, each giving a different object. The weight $|\lambda|$ is the sum of all parts. The statistic $\operatorname{div}(\lambda)$ counts the occupied part sizes, and $U_2(\sum_{j\ge0}a_j q^j)=\sum_{j\ge0} a_{2j}q^j$.
