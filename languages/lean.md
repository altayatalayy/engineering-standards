# Lean

- State assumptions, preconditions and invariants explicitly. Keep formal models
  focused and specifications independent of the implementation under test.
- Reuse standard definitions and lemmas where possible. Keep module dependencies
  simple.
- Use descriptive names and explicit result types for public declarations. Lay
  out complex expressions and inductive constructors for readability.
- Split proofs into focused lemmas. Use automation for routine reasoning while
  keeping important steps clear. Avoid dependence on incidental implementation
  details.
- Check invariants, failure conditions and preservation of semantics. Use
  counterexamples to test specifications where useful.
- Keep theorem statements faithful to the requirements. Document unsupported
  cases and limits.
- Compile required proofs. Remove `sorry`, `admit` and unjustified axioms before
  completion. Audit important results with `#print axioms`.
