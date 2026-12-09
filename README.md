# Knuth–Stolarsky for addition chains

**[Read the proof (PDF)](manuscript/KS-Full-Proof.pdf)** · [LyX source](manuscript/KS-Full-Proof.lyx) · [Final Lean theorems](KnuthStolarsky.lean) · [Guide to the proof modules](PROOF-GUIDE.md)

Let $\ell(n)$ be the minimum number of additions in an addition chain for the positive integer $n$. Let $\nu(n)$ count its ones in binary, and write $s(n)=\ell(n)-\lfloor\log_2 n\rfloor$. The theorem proved here is

$$\nu(n)\le 2^{s(n)}.$$

Each step may add any two earlier entries, including two copies of the same entry. The formalization covers nonstar chains and the length-zero chain for $n=1$.

## Where to start

[Endpoint.lean](Endpoint.lean) defines an addition chain and the statement for an arbitrary chain of length $r$. [PhysicalOptimum.lean](PhysicalOptimum.lean) defines the minimum length over such chains. [KnuthStolarsky.lean](KnuthStolarsky.lean) proves the arbitrary-chain bound as `KS.knuth_stolarsky` and the shortest-chain formulation above as `KS.optimal_population`.

## Build and check

Install [Lean's toolchain manager, Elan](https://lean-lang.org/install/), and Git. From the repository root run:

```sh
lake build
lake env lean Audit.lean
```

The project pins Lean 4.33.1 in [lean-toolchain](lean-toolchain) and its Mathlib revision in [lake-manifest.json](lake-manifest.json). The first build needs the dependencies. To fetch precompiled Mathlib files before building, run `lake exe cache get`. The audit prints the axioms of the final theorems as well as intermediate results. The recorded local check for both final theorems gives `propext`, `Classical.choice`, and `Quot.sound`.

## Origin and acknowledgments

The manuscript is by Neill Clift with OpenAI Codex. Its acknowledgments describe Clift's graph and path–edge work, the collaborative interval and fork arguments and Lean formalization, and the contribution from a Gemini review. The modular sources come from the [original research commit](https://github.com/NeillClift/open-math-agents/tree/554e0aca60b41334032a737a14f9c8daa82a2a4f/research/knuth-stolarsky/lean). The source repository's [license and notices](upstream/lefttosolve/) are included for reference.

Independent review is welcome. The public [LeftToSolve statement](https://lefttosolve.com/p/oeis-a003313) gives the target used there. The [split submission](https://github.com/lefttosolve2/open-math-agents/pull/240045) tracks its separate verification.
