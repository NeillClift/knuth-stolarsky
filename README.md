# Knuth–Stolarsky for addition chains

[Read the paper](https://github.com/NeillClift/knuth-stolarsky/blob/96698ca37fde50361f8b6a0d3d070ed56fcccb8e/manuscript/KS-Full-Proof.pdf) · [Proof guide](PROOF-GUIDE.md) · [Statement](Challenge.lean) · [Solution](Solution.lean)

## What the comparison checks

The [Challenge](Challenge.lean) and [Solution](Solution.lean) state one theorem,
`KS.knuth_stolarsky_lower_bound`. Start at 1 and add any two earlier entries,
allowing both to be the same. If the result after $r$ additions is $n \ge 1$,
and $\nu(n)$ counts the ones in its binary expansion, then

$$r \ge \lfloor\log_2 n\rfloor + \lceil\log_2\nu(n)\rceil.$$

The first term measures the size of the target. The second depends on the number of ones in its binary expansion. This distinction matters when proving the optimality of
exponentiation algorithms. For instance, an argument based on doubling alone
requires at least four multiplications to compute $x^{15}$ from $x$.
The four ones in $15=1111_2$ raise the bound to five. The chain
$1,2,3,5,10,15$ attains it. More generally, setting $n=2^m-1$ for $m\ge1$
gives the lower bound $m-1+\lceil\log_2 m\rceil$. The Scholz–Brauer conjecture
asks for an upper bound involving the shortest chain for $m$. That is a
separate question.

### Scope and comparison with the literature

[Stolarsky](https://doi.org/10.4153/CJM-1969-077-x) asked how fast binary
weight could grow across the components of an addition chain. Knuth stated
the population question for shortest chains in *The Art of Computer Programming*,
volume 2, §4.6.3, exercise 29.
[Schönhage](https://doi.org/10.1016/0304-3975%2875%2990008-0) established
the earlier bound $\log_2 n+\log_2\nu(n)-2.13$. The exact integer bound
above is the one in [OEIS A003313](https://oeis.org/A003313).

The statement expands the [Left to Solve formulation](https://github.com/NeillClift/open-math-agents/blob/554e0aca60b41334032a737a14f9c8daa82a2a4f/statements/oeis-a003313.lean)
directly into its hypotheses. It allows decreases, unused entries, repeated
values and steps omitting the immediately preceding value. Only the entries
from index 0 through $r$ matter. The case $n=1$ includes $r=0$. There is no
restriction on the largest binary weight encountered or on the length of a chain.

Why does this agree with the usual minimum over strictly increasing chains?
Discard entries exceeding $n$, keep one copy of each remaining value and sort.
Every retained value above 1 has two smaller positive parents. Both survive
and occur earlier, even when one parent supplies both operands. This gives
an increasing chain with at most $r$ additions.
[`KS.Endpoint.normalize`](Endpoint.lean) proves this step. Consequently the
two lower bounds are equivalent.

### Proof and provenance

The unrestricted argument descends from a hypothetical shortest counterexample
while preserving the values needed by the later part of the chain. At a
surviving fork it preserves two outputs. The proof uses weighted interval
graphs and reduces the remaining possibilities to a finite calculation
checked in Lean. The [proof guide](PROOF-GUIDE.md) explains the reduction
and the coverage proofs. The comparison uses only the standard axioms
`propext`, `Classical.choice` and `Quot.sound`. The deliberate `sorry` is
confined to the independent statement in the Challenge.

The [research version](https://github.com/NeillClift/open-math-agents/tree/554e0aca60b41334032a737a14f9c8daa82a2a4f/research/knuth-stolarsky/lean)
already contained the unrestricted Lean proof. This submission continues the
same development and makes the hypotheses explicit for comparison. It claims
no independent priority. Neill Clift provided the path and matrix approach,
computational investigations and mathematical direction. OpenAI Codex agents
developed the interval and fork arguments with Clift, wrote and checked the
Lean proof and helped prepare the manuscript and submission. A Gemini review
contributed to earlier steps. No independent human peer review is claimed.
[formalization.yaml](formalization.yaml) records the sources, contributions
and scope. The submission uses the [Apache License 2.0](LICENSE).

## Build and inspect

Install [Elan](https://lean-lang.org/install/) and Git. The checkout selects
Lean 4.36.0 and pins [Mathlib](https://github.com/leanprover-community/mathlib4/tree/fc4f59e577feb1a4956671bc04ac18aaaf8cd842).
Use the repository root as the working directory.

```sh
lake exe cache get
lake build
lake env lean Audit.lean
```

The first command fetches prebuilt dependencies. To limit the download to the
imports this development needs, see the [build workflow](.github/workflows/check-lean.yml).
The audit prints the dependencies of the main theorems, including the final
declaration in Solution. It imports the proofs independently of the Challenge.

On Linux with bubblewrap and unprivileged user namespaces available, run
`bash scripts/verify-comparator.sh` after the build. This invokes Lake Comparator
and requests independent checks by con-ron and NanoDa in addition to the Lean
kernel. The temporary kernel configuration leaves [comparator.json](comparator.json)
unchanged. See [Palomar's submission guide](https://palomar-registry.org/how-to-submit)
for the registry's own verification and review procedure.

## Files and attribution

* [Endpoint.lean](Endpoint.lean) defines the sequence predicate and proves normalization.
* [PhysicalOptimum.lean](PhysicalOptimum.lean) defines minimum length for strictly increasing chains.
* [KnuthStolarsky.lean](KnuthStolarsky.lean) proves the theorem for every chain
  and derives the minimum-length and population forms.
* [Audit.lean](Audit.lean) reports the axioms of the main and intermediate results.

The independent statement credits @mattdorman for the Left to Solve formulation.
The submission adapts the [earlier Lean sources](https://github.com/NeillClift/knuth-stolarsky/tree/96698ca37fde50361f8b6a0d3d070ed56fcccb8e)
to the module system. It retains the [original license](upstream/lefttosolve/LICENSE)
and [notices](upstream/lefttosolve/NOTICE). The paper is linked separately.
