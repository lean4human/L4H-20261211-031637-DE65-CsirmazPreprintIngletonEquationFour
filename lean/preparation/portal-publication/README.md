# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Csirmaz’s preprint inequality for the sum of two Ingleton expressions

## Original statement

    Give an inductive proof that for every integer $k\ge 1$ the following inequality holds for every six-variable almost-entropic profile and every discrete joint law with finite marginal entropies, in any fixed logarithm base $\beta>1$.
    
    $$
    (2^k-1)S+I(x;y\mid a)+(k2^k-k)A+k2^kB\ge 0.
    $$

## Source or original work

    Laszlo Csirmaz, Revisiting the Stability of the Ingleton Inequality: A Tropicalization-Free Approach, arXiv preprint 2607.16773, version one, 18 July 2026. Section Six, page six, equation (4), and the closing request for a formal inductive proof at every positive integer depth.

## Definitions and assumptions

    Let $H(W)$ be the entropy coordinate of the block $W$ of the six labels $x,y,a,b,c,d$. Concatenation denotes union and $H(\varnothing)=0$. Use the following definitions of mutual information and conditional mutual information.
    
    $$
    I(P;Q\mid W)=H(PW)+H(QW)-H(W)-H(PQW),\qquad I(P;Q)=I(P;Q\mid\varnothing).
    $$
    
    With the Ingleton expression $G(p,q)$ sharing the first pair $x,y$, define the quantities in the inequality as follows.
    
    $$
    \begin{aligned}
    G(p,q)&=-I(x;y)+I(x;y\mid p)+I(x;y\mid q)+I(p;q),\\
    A&=I(x;a\mid y)+I(y;a\mid x),\\
    B&=I(x;b\mid y)+I(y;b\mid x),\\
    S&=G(a,b)+G(c,d)+A-B.
    \end{aligned}
    $$
    
    The almost-entropic profiles form the Euclidean closure on the 63 nonempty-block coordinates of the entropy vectors of all six-variable joint laws with finite alphabets in the chosen base. The six finite alphabet sizes may vary independently.
    
    For the discrete case, use one joint law for the six variables. Write $p_W$ for its marginal mass function on $W$ and assume that the entropy atoms $-p_W(z)\log p_W(z)$ are summable for every nonempty $W$, with $0\log 0=0$. Then $H(W)=(\log\beta)^{-1}\sum_z -p_W(z)\log p_W(z)$, where $\log$ is the natural logarithm.
