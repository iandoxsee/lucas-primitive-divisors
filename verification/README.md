# Checking the proof

The repository is a standalone Lake project. [FirstPrimes.lean](../FirstPrimes.lean) imports two modules, [CheckSigned](../FirstPrimes/Primitive/CheckSigned.lean) and [CheckNorm](../FirstPrimes/Primitive/CheckNorm.lean). Their imports supply all 194 local proof modules. The only direct package dependency is Mathlib. Both the [toolchain](../lean-toolchain) and [dependency revisions](../lake-manifest.json) are pinned.

## Reproduce the run

Install [Elan](https://github.com/leanprover/elan), Git and Bash. From a fresh checkout, run

```bash
lake exe cache get
bash verify.sh
```

Leave the manifest in place. If the computer is short of memory, try `LEAN_NUM_THREADS=1 bash verify.sh`. The default in the script is three threads. Lake can reuse build products on later runs. A new checkout gives a fresh local build.

The [verifier](../verify.sh) stops if any of its three steps fails.

1. **Build the proof library.** `lake build FirstPrimes` elaborates the source files and checks their proofs. Some intermediate lemmas take explicit hypotheses about arithmetic transfer or reciprocity. Those are local conditional lemmas. Inspect the unconditional statements below to see exactly what the final results require.
2. **Check the statements.** [Statements.lean](Statements.lean) defines the recurrence and the prime condition again. It proves by induction that its recurrence equals the one in the library, then derives the three results using the library theorems. This file also prints axiom dependencies for selected applications. It checks the formulation and does not provide a second mathematical proof.
3. **Run the kernel replay.** [Replay.lean](Replay.lean) starts at the library root and follows all local imports. It imports external dependencies into a base environment and checks that the main results are absent from that environment. It sends the local declarations to Lean's kernel for replay and checks that each is present afterward. It also traverses the replayed declarations' axiom dependencies and rejects anything outside `propext`, `Classical.choice` and `Quot.sound`.

The replay rejects new local axioms and unexpected partial or unsafe declarations. It excludes compiler-generated unsafe recursion helpers and reuses a theorem from the base only if its name and type agree. The [run summary](lean.txt) gives the counts. The statement checks and replay use the same Lean release. They do not constitute review by an independent proof assistant or human referee.

## Inspect the quantifiers

| Question | File and declaration |
|---|---|
| How is the minus-sign recurrence defined? | [TargetEquivalence.W](../FirstPrimes/TargetEquivalence.lean) |
| What makes a prime a witness? | [SplitLucas.Witness](../FirstPrimes/Primitive/SplitLucas.lean) |
| Where are both signs of the coefficients allowed? | [CheckSigned.eventual](../FirstPrimes/Primitive/CheckSigned.lean) |
| Which positive squares qualify? | [CheckSigned.square_eventual](../FirstPrimes/Primitive/CheckSigned.lean) |
| When is the threshold independent of the first coefficient? | [GeneralFamilies.eventual](../FirstPrimes/Primitive/GeneralFamilies.lean) |
| Where are the four small thresholds proved? | [FourFamilies.all_four](../FirstPrimes/Primitive/CheckFamilies.lean) |
| Which primes must divide the squarefree index in the norm test? | [NormSixteen.signed](../FirstPrimes/Primitive/CheckNorm.lean) |
| Why can the cutoff depend on the sequence? | [HighDigit.negative_exception](../FirstPrimes/Primitive/HighDigitChecks.lean) |

## Optional numerical checks

From the repository root, use Python 3.10 or newer with assertions enabled. All four scripts use the standard library.

```bash
for test in tests/audit_*.py; do
  python3 "$test" || exit 1
done
```

These checks use integer arithmetic separate from the Lean proofs. The [recorded output](numerical.txt) includes deliberate tests of failures outside the theorem hypotheses. Samples can overlap across scripts. Their counts say nothing about the density of exceptions.

## Provenance

Ian Doxsee used Astra 6.3 extensively in the mathematics, formalization, software and exposition. The project was extracted from [this research revision](https://github.com/iandoxsee/polygon-tilings/tree/33b3540c0eacec43d6d08bcd899d3281d46eb102/working-notes). The supporting arithmetic comes from its Lean library. The application modules now have the import prefix `FirstPrimes.Primitive`. Historical references to `split-four.md` and `lattice-digit.md` in source comments refer to the [research notes](https://github.com/iandoxsee/polygon-tilings/tree/33b3540c0eacec43d6d08bcd899d3281d46eb102/working-notes/lucas-frontier/sieve). They are background reading. The build and replay need no external mathematical assumptions from those notes.
