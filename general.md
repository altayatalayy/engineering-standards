# General

- Write clear English. Prefer short sentences, concrete verbs and consistent
  terminology.
- Keep modules focused and public interfaces small. Add abstractions for current
  requirements.
- Prefer explicit control flow. Remove dead code, redundant wrappers and
  repeated logic.
- Choose concise names that describe purpose. Group related declarations and
  operations. Separate logical groups with a single blank line. Avoid dense
  one-line declarations.
- Keep lines within 100 characters where practical. Use the project's formatter.
- Explain non-obvious constraints, invariants, ownership and tradeoffs in
  comments. Remove stale comments and avoid narrating edits.
- Validate external input at system boundaries. Reserve assertions for internal
  invariants.
- Report failures early. Preserve useful error details and give the reader a
  clear next step.
- Prefer long command options in scripts and documentation when available.
