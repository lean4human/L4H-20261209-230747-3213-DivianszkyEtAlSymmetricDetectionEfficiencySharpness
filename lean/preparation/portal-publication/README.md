# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Diviánszky–Márton–Bene–Vértesi question on sharpness of the symmetric detection-efficiency bound

## Original statement

    Consider a prepare-and-measure experiment in which Alice sends a qubit prepared according to her input $x$. Bob chooses a binary qubit measurement according to his input $y$. With common detection efficiency $\eta\in[0,1]$, a successful detection reports $+1$ or $-1$ and a failed detection is recorded as a third outcome $0$.
    
    Let $\eta_{\mathrm{gen}}$ be the infimum of the efficiencies at which some such experiment with finitely many preparations and measurement settings produces a full three-outcome probability table that cannot be simulated by sending one classical bit with shared randomness. Allow arbitrary qubit states and binary qubit measurements on successful detection.
    
    The paper obtains $1/K_D$ as the critical efficiency for rank-one projective measurements when failed detections are assigned to $+1$. Is the resulting upper bound for the general model sharp, that is, does $\eta_{\mathrm{gen}}=1/K_D$?

## Source or original work

    Péter Diviánszky, István Márton, Erika Bene and Tamás Vértesi. Certification of qubits in the prepare-and-measure scenario with large input alphabet and connections with the Grothendieck constant. Scientific Reports 13, 13200 (2023), DOI 10.1038/s41598-023-39529-0. arXiv:2211.17185v2. §II.C, printed and PDF p. 6, right column, final sentence of the paragraph immediately after Eq. (38), beginning “It should be noted, however”.

## Definitions and assumptions

    Let $n,m\ge 1$ be the numbers of preparations and measurement settings. Write $\rho_x=(I+a_x\cdot\sigma)/2$ with $a_x\in\mathbb R^3$ and $\|a_x\|_2\le1$. Here $\sigma$ is the vector of Pauli matrices. For setting $y$, the binary observable is $t_y I+v_y\cdot\sigma$, with $t_y\in\mathbb R$, $v_y\in\mathbb R^3$ and $|t_y|+\|v_y\|_2\le1$. The common efficiency gives
    $$
    p_\eta(0\mid x,y)=1-\eta,\qquad
    p_\eta(b\mid x,y)=\frac{\eta}{2}\bigl(1+b(t_y+a_x\cdot v_y)\bigr)
    \quad(b\in\{-1,1\}).
    $$
    A classical simulation is a convex combination of deterministic protocols. Each protocol sends a bit $f(x)$ and outputs $g(f(x),y)\in\{-1,0,1\}$. The mixture weights are independent of the inputs, and the mixture must reproduce the probabilities for all three outcomes at every pair $(x,y)$.
    
    For a real $n\times m$ witness matrix $M$, define
    $$
    \begin{aligned}
    S(M)&=\sum_{x,y}M_{xy},\\
    L_2(M)&=\max_{f:\{1,\ldots,n\}\to\{0,1\}}
       \sum_{c\in\{0,1\}}\sum_y\left|\sum_{x:f(x)=c} M_{xy}\right|,\\
    q(M)&=\max_{\substack{a_x,v_y\in\mathbb R^3\\\|a_x\|_2=\|v_y\|_2=1}}
       \sum_{x,y} M_{xy}\,a_x\cdot v_y .
    \end{aligned}
    $$
    In Eq. (19), $K_D$ is the supremum of $(q(M)-S(M))/(L_2(M)-S(M))$ over such matrices of all positive finite sizes with $L_2(M)>S(M)$.

## Source attribution

Authors: Péter Diviánszky, István Márton, Erika Bene, Tamás Vértesi

Location: §II.C, printed and PDF p. 6, right column, final sentence of the paragraph immediately after Eq. (38), beginning “It should be noted, however”.

Diviánszky, Márton, Bene and Vértesi derive the critical efficiency as the reciprocal of the witness ratio for rank-one projective measurements when failures are assigned to the positive outcome, in Equation 38. They bound that ratio between 1.5682 and 2 in Equation 22 and pose sharpness for the general model immediately after Equation 38.

Previous manuscript commit: `6686f1290e525e901530fca417677680706aa0ca`

## 中文题面

在制备与测量实验中，Alice 根据输入 $x$ 制备并发送一个量子比特。Bob 根据输入 $y$ 选择一个二结果量子比特测量。共同探测效率为 $\eta\in[0,1]$。探测成功时报告 $+1$ 或 $-1$，探测失败时记录第三种结果 $0$。

设 $\eta_{\mathrm{gen}}$ 为下列效率的下确界。在该效率下，存在一个具有有限多个制备和测量设置的上述实验，其完整三结果概率表无法用共享随机性下的一比特经典通信复现。允许任意量子比特态，探测成功时允许任意二结果量子比特测量。

原文对秩一投影测量且将探测失败归为 $+1$ 的情形得到临界效率 $1/K_D$。该值作为一般模型临界效率的上界是否尖锐，即是否有 $\eta_{\mathrm{gen}}=1/K_D$？
