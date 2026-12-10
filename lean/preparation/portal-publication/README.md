# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s power-of-two residue conjecture for OEIS A246423

## Original statement

    For each nonnegative integer $n$, define the term $a(n)$ of OEIS A246423 by
    $$
    Q_j(t)=\sum_{k=0}^{j}\binom{j}{k}^{2}t^k,\qquad
    F(x)=\sum_{j\geq 0}\frac{x^j Q_j(2x)Q_j(3x)}{(1-3x)^{2j+1}},
    \qquad a(n)=[x^n]F(x).
    $$
    Show that all $a(n)$ are integers and $a(0)=1$. For every integer $n\geq 1$, prove that $a(n)\equiv 2\pmod{4}$ holds exactly when $n=2^k$ for some integer $k\geq 2$, and that $a(n)\equiv 0\pmod{4}$ at every other positive index.

## Source or original work

    Paul D. Hanna, The On-Line Encyclopedia of Integer Sequences, A246423 (entry dated 25 August 2014), COMMENTS, with the generating function in Name and starting index in OFFSET.

## Definitions and assumptions

    The generating function is taken in $\mathbb{Q}[[x]]$. The notation $[x^n]$ extracts the coefficient of $x^n$. Each denominator has constant coefficient $1$, and only summands with $0\leq j\leq n$ contribute to $a(n)$.
