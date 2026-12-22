# Prove it, break it, build on it

The WEWay Method is the original work of Michelle Farkas (Shills). This repository states it as mathematics and proves it in Lean 4. The goal is simple: **we want other people to check it.** Every kind of independent check helps, including the ones that find problems.

## 1. Re-check the proofs

Run `./verify.sh` (or `.\verify.ps1` on Windows) as the README describes. Then open an issue titled "Re-checked on ..." with:

- your operating system,
- the formal-conjectures commit the script used (`git -C .verify/formal-conjectures rev-parse HEAD`),
- the last lines of the output.

A success report is useful: it shows the proofs check on machines other than ours. If the build fails, paste the full error.

To see what each theorem rests on, add `#print axioms <name>` to a file and build. Every theorem should use only `propext`, `Classical.choice` and `Quot.sound`, or fewer. `checks/run.sh` (Linux) checks this for all of them at once. [SOUNDNESS.md](SOUNDNESS.md) lists the gaps we know of.

## 2. Try to break the model

A Lean proof only shows that the statement follows from the definitions. So the useful questions are about the statements and definitions:

- Does a Lean statement say what the paper says it does? Point to any gap.
- Is there a hidden assumption, such as two players only, a fixed α, or a particular payoff shape, that makes a result weaker than it sounds?
- Is there a modelling choice you would make differently, and does a result survive it?

Open an issue with the label `model critique`, or start a thread in Discussions.

## 3. Prove something new

The open problems are issues labelled [help wanted](https://github.com/shills81/wewaymethod/labels/help%20wanted). To contribute a proof:

1. Fork the repo and add or extend a file in `lean/`, in the same style (formal-conjectures conventions, a header comment that says what is proved).
2. Run `./verify.sh` and make sure it passes with no `sorry`. A statement with `sorry` is welcome too, as long as it is clearly marked as open.
3. If you add or change a statement, run `checks/run.sh --write` and commit `checks/claims.lock`, so that the change is visible in review. For a new main theorem, add a worked case to `checks/WEWayWitness.lean`.
4. Open a pull request that says which issue it addresses.

Counterexamples are results. If you show a conjecture is false, prove the counterexample in Lean the way `expand_circle_naive_false` does.

## 4. Test it with real people

Every theorem here is true **in the model**. Whether people behave as the model says is an empirical question, and the paper (Section 9) describes the study that would test it. Its core prediction could fail: joint outcomes peak near α = 1/2 and fall off toward ME and toward WE. If you can run or help design that study, open an issue labelled `real-world study`.

## Ground rules

- Credit **Michelle Farkas (Shills)** for the WEWay Method in anything you publish that uses or builds on it.
- Text, docs and drawings are CC BY 4.0. Lean code is Apache 2.0. By contributing, you agree that your contribution is licensed the same way.
- The marks ("WE > ME"™, "The WE Way"™, "What's in it for WE?"™, "Turn ME into WE"™, "WE before ME"™, Energy Always Finds Its People™, WE Reset™) are not licensed. Write them exactly as shown. See [TRADEMARKS.md](TRADEMARKS.md).
- Be kind and specific. Disagree with claims, not people. That is The WE Way™.
