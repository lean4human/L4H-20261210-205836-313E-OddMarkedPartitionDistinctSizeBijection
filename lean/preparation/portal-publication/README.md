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

    Shane Chern, Dennis Eichhorn, Shishuo Fu, and James A. Sellers, Convolutive sequences, III: A bijective approach to the 2-convolutivity of the PDO function and beyond, arXiv:2611.39282v1 (29 November 2026). Section Six, first question, Equation Six dot One, printed page twenty.

## Definitions and assumptions

    $\mathrm{PDO}$ is the set of partitions into positive odd parts with exactly one marked occurrence of each part size present. A size of multiplicity $m>0$ has $m$ possible positions for its mark, each giving a different object. The weight $|\lambda|$ is the sum of all parts. The statistic $\operatorname{div}(\lambda)$ counts the occupied part sizes, and $U_2(\sum_{j\ge0}a_j q^j)=\sum_{j\ge0} a_{2j}q^j$.

## Source attribution

Authors: Shane Chern, Dennis Eichhorn, Shishuo Fu, James A. Sellers

Location: arXiv:2611.39282v1. Section Six, first question, Equation Six dot One, printed page twenty.

Chern, Eichhorn, Fu, and Sellers asked for a bijective proof of the refined identity in the first question of Section Six. The paper credits Fu and Sellers, in Theorem One dot Three of Reference Seven, with the analytic proof. Theorem One dot One of the source gives the unrefined bijection for marked odd partitions. Theorem Five dot One refines Kim’s bijection by preserving the signed length difference in the odd-part pair of the distinct-part model. The fixed Trureturing development gives a reversible correspondence for each weight index and occupied-size count in Equation Six dot One.

Previous manuscript commit: `bebe26bf60404888200fa3d994d32114239f1c4d`

## 中文题面

对任意 $n,k\in\mathbb{Z}_{\ge 0}$，构造下列两集合之间的双射，并给出逆映射。

$$
\bigl\{\lambda\in\mathrm{PDO}\bigm| |\lambda|=2n,\ \operatorname{div}(\lambda)=k\bigr\}
\longleftrightarrow
\bigl\{(\mu,\nu)\in\mathrm{PDO}^2\bigm|
|\mu|+|\nu|=n,\ \operatorname{div}(\mu)+\operatorname{div}(\nu)=k\bigr\}.
$$

右侧为有序对。同一大小若出现在两个分量中，就在各分量中各计一次。允许空分量。当 $n=k=0$ 时，空分拆对应由两个空分拆组成的有序对。

这正是式 (6.1) 按系数要求的双射。

$$
U_2\!\left(\sum_{\lambda\in\mathrm{PDO}}x^{\operatorname{div}(\lambda)}q^{|\lambda|}\right)
=\left(\sum_{\lambda\in\mathrm{PDO}}x^{\operatorname{div}(\lambda)}q^{|\lambda|}\right)^2.
$$

## 中文来源说明

Shane Chern、Dennis Eichhorn、Shishuo Fu、James A. Sellers，《卷积序列 III：PDO 函数二重卷积性的双射方法及其推广》，arXiv:2611.39282v1（2026 年 11 月 29 日）。第六节第一问，式六点一，论文第二十页。

## Mathematical value

The bijection explains PDO two-convolutivity at every weight and every number of occupied sizes, with a reversible correspondence on the marked objects.

## 中文价值说明

对每个重量和每个部件大小种数，这个双射用带标记分拆及其有序对解释 PDO 的二重卷积关系，且可以用逆映射恢复输入。
