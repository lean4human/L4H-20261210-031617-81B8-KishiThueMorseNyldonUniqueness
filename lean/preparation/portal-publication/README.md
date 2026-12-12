# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Uniqueness of the type-(1) Nyldon factorization of the infinite Thue–Morse word

## Original statement

    Prove that for any two type-(1) Nyldon factorizations $(u_i)_{i\ge 1}$ and $(v_i)_{i\ge 1}$ of the infinite Thue–Morse word $T$, one has $u_i=v_i$ for every $i\ge 1$.

## Source or original work

    Kaisei Kishi, Kazuki Kai, Yuto Nakashima, Shunsuke Inenaga, and Hideo Bannai, Nyldon Factorization of Thue-Morse Words and Fibonacci Words, arXiv:2507.23659v2 (11 September 2025). DOI 10.48550/arXiv.2507.23659. §1, final paragraph, printed and PDF p. 2, “Our result gives a factorization in type-(1). However, we have not shown its uniqueness yet.”

## Definitions and assumptions

    Order the binary alphabet by $a<b$ and use the induced lexicographic order on finite words, with a proper prefix preceding the word that extends it. A Nyldon word is a nonempty finite word that cannot be written as a lexicographically nondecreasing concatenation of two or more shorter Nyldon words. In particular, each single letter is Nyldon.
    
    Let $T$ be the one-sided infinite Thue–Morse word starting with $a$, the limit of the finite words $T_0=a$ and $T_{k+1}=T_k\overline{T_k}$, where the bar exchanges $a$ and $b$. Equivalently, its letter at zero-based index $n$ is $a$ when the binary digit sum of $n$ is even and $b$ when it is odd.
    
    A type-(1) Nyldon factorization of $T$ is a sequence $(u_i)_{i\ge 1}$ of finite Nyldon words satisfying $u_i\preceq u_{i+1}$ for all $i\ge 1$ and whose infinite concatenation is $T$. This last condition means every finite concatenation $u_1\cdots u_k$ equals the prefix of $T$ of the same length.

## Source attribution

Authors: Kaisei Kishi, Kazuki Kai, Yuto Nakashima, Shunsuke Inenaga, Hideo Bannai

Location: arXiv:2507.23659v2, §1, final paragraph, printed and PDF p. 2, “Our result gives a factorization in type-(1). However, we have not shown its uniqueness yet.” Theorem 3 on p. 7 proves existence.

Kishi, Kai, Nakashima, Inenaga and Bannai give an explicit type-(1) factorization in Theorem 3. The earlier Theorietag 2023 Theorem 3.1 of Fleischmann, Huch and Nowotka establishes uniqueness for class II on right-infinite words. TrureTuring records a Lean theorem for the at-most-one statement over finite totally ordered alphabets.

Previous manuscript commit: `7d94fe3ca9d46e031511e5c6a3ea58979da2fc94`

## 中文题面

证明无限 Thue–Morse 词 $T$ 的任意两个第一类 Nyldon 分解 $(u_i)_{i\ge 1}$ 与 $(v_i)_{i\ge 1}$ 逐项相等，即对每个 $i\ge 1$ 均有 $u_i=v_i$。
