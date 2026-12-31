# Primitive prime divisors of odd multiplicity in Lucas sequences

**Ian Doxsee** · [Lean 4.24.0](lean-toolchain) · [Theorem statements](verification/Statements.lean) · [Reproduce the checks](verification/README.md)

[Illustrated proof guide](https://iandoxsee.github.io/lucas-primitive-divisors/) · [Short version](https://iandoxsee.github.io/lucas-primitive-divisors/?view=short#proof) · [Self-contained HTML](docs/index.html)

Does every sufficiently late term of a Lucas sequence introduce a new prime to an **odd** power? This repository proves that it does for several classes of real-root sequences. In particular, it proves this for **both signs of $Q$ whenever $4$ divides $Q$ and $16$ does not**.

The distinction matters even in small examples. For $P=3$ and $Q=-8$, the sequence starts $0,1,3,17,75$. The prime $5$ first appears in $75=3\cdot5^2$. Its exponent is even, so the fourth term fails the test.

## What the proofs guarantee

Take coprime integers $P,Q$ with $\Delta=P^2-4Q>0$. Define

$$
U_0=0,\qquad U_1=1,\qquad U_{j+2}=P U_{j+1}-Q U_j.
$$

At a successful index $n$ there is a prime $\ell$ such that

$$
\ell\nmid\Delta,\qquad v_\ell(|U_n|)\text{ is odd},\qquad
\ell\mid U_j\iff n\mid j\quad\text{for every } j\ge 0.
$$

In particular, $\ell$ divides no earlier positive-index term. Success at consecutive indices requires a different prime at each one.

| Coefficients | Indices guaranteed | Formal statement |
|---|---|---|
| $4\mid Q$ and $16\nmid Q$, either sign | Every $n\ge N(P,Q)$ | [CheckSigned.eventual](FirstPrimes/Primitive/CheckSigned.lean) |
| $Q=v^2$ with $v>0$, $4\mid v$ and $16\nmid v$ | Every $n\ge N(P,Q)$ | [CheckSigned.square_eventual](FirstPrimes/Primitive/CheckSigned.lean) |
| $Q=4u^2$ or $12u^2$, odd $u$ | Every $n\ge13$ | [FourFamilies.all_four](FirstPrimes/Primitive/CheckFamilies.lean) |
| $Q=8u^2$ or $24u^2$, odd $u$ | Every $n\ge25$ | [FourFamilies.all_four](FirstPrimes/Primitive/CheckFamilies.lean) |
| $Q=16q$, signed odd $q$, including nonsquares | An infinite set of indices described [below](#the-norm-test) | [NormSixteen.signed](FirstPrimes/Primitive/CheckNorm.lean) |

The first two results allow **any factorization of the index**, including arbitrarily many primes and arbitrary exponents. The next two give explicit bounds inside the first class. For positive $Q$ in the first class, [a single bound depending only on $Q$](FirstPrimes/Primitive/GeneralFamilies.lean) works for all eligible $P$.

![Every index from 13 for (3, −4) and from 7 for (19, 16) is covered. Two comparison sequences with the same Q have exceptions.](docs/signed-cutoffs.svg)

The [cutoff guide](docs/signed-cutoffs.md) explains how to calculate sufficient bounds and why changing $P$ can matter. These bounds need not be optimal.

## How to read the proof

1. **Turn a missing prime into a square.** Remove the contribution of earlier indices using the divisor structure of the sequence. For $4\mid Q$ and $n>3$, failure is equivalent to a [precise square condition](docs/square-criterion.md).
2. **Use the square in two ways.** Factoring over roots of unity gives two integral pairings. Comparing them produces parity equations. The [four-family proof](docs/four-families.md) explains why these equations become incompatible for large indices.
3. **Handle both signs and positive squares.** A [comparison of products](docs/signed-cutoffs.md) controls signs across all real embeddings. A second factorization gives the positive-square theorem.
4. **Pass to subsequences.** Taking every $d$th term transfers the result to specific pairs of coefficients with arbitrarily large powers of two in $Q$. The [sampling guide](docs/high-digit.md) explains which pairs qualify and proves a limitation of the original test.

### The norm test

For $Q=16q$ with $q$ odd, a different argument keeps a term that the first parity test loses. Write $s(a)$ for the product of primes occurring to odd exponent in a positive integer $a$. Choose an odd squarefree $m>3$ with $4\mid\varphi(m)$ and $s(|q|)\mid m$. When $Q<0$, also require $s(\Delta)\mid m$.

The guaranteed index is $m$ if the **signed** $q\equiv1\pmod4$, and $2m$ otherwise. There are infinitely many choices, since one can include all required primes and then add arbitrary new odd primes. Two distinct odd prime factors suffice for the totient condition. This argument alone leaves gaps between indices.

![For m = 15 the product of four conjugates gives 3 or 5 modulo 8, whereas a signed odd square gives 1 or 7.](docs/norm-sixteen.svg)

[Read the norm proof](docs/norm-sixteen.md) · [Inspect the paired examples for positive and negative Q](FirstPrimes/Primitive/CheckNorm.lean)

## Rebuild from source

Install [Elan](https://github.com/leanprover/elan) and Git, then run these commands in a Bash shell.

```bash
git clone https://github.com/iandoxsee/lucas-primitive-divisors.git
cd lucas-primitive-divisors
lake exe cache get
bash verify.sh
```

The project pins Lean and Mathlib. The cache command downloads compiled dependencies. The verifier builds the local proofs, checks a [separate statement of the recurrence and theorems](verification/Statements.lean), reports their axioms and replays the library in Lean's kernel. See the [verification guide](verification/README.md) for the recorded run and optional numerical tests.

## Scope and attribution

These are partial results toward the question in [Andrew Granville, §7](https://arxiv.org/abs/1212.6306), with $b=P$ and $c=-Q$ in his notation. The results leave general coefficients and nonreal roots open. They give no universal cutoff of 31. No priority claim is made. Independent human review is welcome.

Ian Doxsee used **Astra 6.3** extensively for mathematical exploration, proof development, Lean formalization, testing and exposition. This standalone project consolidates the [original research sources](https://github.com/iandoxsee/polygon-tilings/tree/33b3540c0eacec43d6d08bcd899d3281d46eb102/working-notes/lucas-frontier/sieve). No files from that repository are required to build these proofs.
