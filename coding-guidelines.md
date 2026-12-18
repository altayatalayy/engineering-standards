# Coding guidelines

Apply these defaults where relevant. Follow the project's documented conventions
and toolchain.

## General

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

## Commits

- Keep each commit focused. Separate unrelated changes and avoid incidental
  formatting.
- Use `<type>: <imperative summary>`. Choose a type such as `feat`, `fix`,
  `docs` or `test`. Start the summary in lowercase, omit the final period and
  aim for 72 characters or fewer.
- Describe the outcome. Reference a related issue when applicable using the
  project's convention.
- When the subject needs context, leave a blank line and explain the reason and
  impact. Call out breaking changes, deferred work and verification limits.
- Review the staged diff, run `git diff --cached --check` and run relevant
  tests.
- Get explicit agreement before rewriting shared history or including unrelated
  user changes.

## Testing and CI

- Test deterministic logic with focused unit tests. Cover observable behavior
  and failure paths.
- Use integration tests for interactions with services, binaries, filesystems
  and processes.
- Keep fixtures small, make setup and cleanup explicit, and avoid timing
  assumptions.
- Keep test instructions current. Document manual steps and keep useful logs and
  artifacts.

## Documentation

- Keep READMEs focused on purpose, quick start and common workflows. Move
  detailed guidance to dedicated documentation.
- Describe features by purpose. Avoid exhaustive inventories and unnecessary
  implementation details.
- Write for people and coding agents who have no prior context. State current
  behavior, constraints and required actions directly.
- Use headings, short lists and examples that clarify a rule. Avoid repetition.
- Keep examples aligned with the implementation. Omit task narration and
  abandoned approaches. Include history only when it helps readers migrate or
  understand a design decision.

## Bash

- Validate arguments and check required commands with `command -v` before making
  changes.
- Check failures explicitly. Use shell options such as `errexit`, `nounset` and
  `pipefail` only when their behavior fits the script.
- Write diagnostics to standard error and return a nonzero status on failure.
- Quote expansions unless splitting or pattern matching is deliberate. Prefer
  local variables.
- Keep control flow linear. Avoid unnecessary pipelines, subshells and hidden
  global changes.
- Make destructive actions explicit and validate their targets.

## Docker

- Use focused images, explicit base versions and a small build context. Exclude
  irrelevant files.
- Keep credentials and private keys out of images, layers and build arguments.
- Separate build, test and runtime stages when their dependencies differ.
  Install only required packages and clean temporary data in the same layer.
- Make builds reproducible and noninteractive. Scope package manager settings to
  the build. Set a locale explicitly when required.
- Use build caches where useful. Keep stage names clear and entrypoints simple.
- Prefer `COPY` for local files. Set permissions and ownership during the copy
  when possible. Use `ADD` only when its additional behavior is intentional.

## Python

- Use precise annotations that match runtime behavior. Avoid unnecessary casts,
  broad unions and `Any`. Use generics when they capture a real relationship
  between types.
- Use `Literal` for fixed values, `TypedDict` for known dictionary shapes and
  `Path` for paths. Choose concrete collection types when their behavior
  matters.
- Keep parsed arguments typed. Validate external data before using it.
- Raise exceptions for exceptional failures. Reserve `Never` as a return type
  for functions that cannot return normally.

## Zig

- Format with `zig fmt`. Prefer focused structs and functions. Introduce generic
  or compile-time APIs only when necessary.
- Use enums for closed sets and tagged unions for alternatives with distinct
  data.
- Use error unions for recoverable failures and narrow error sets at public
  boundaries. Preserve error details. Avoid panics and `unreachable` for
  possible runtime failures.
- Pass dependencies explicitly. Construct platform-specific I/O at the
  application boundary. Group related dependencies in a focused context when
  useful. Use standard logging facilities.
- Pass an allocator interface named `alloc` to allocating functions. Name
  concrete allocators by purpose. Use arenas when allocations share a lifetime
  and bulk cleanup is appropriate.
- Document ownership transfers and borrowed lifetimes. Keep backing storage
  alive for as long as returned slices or pointers are valid.
- Arrange cleanup immediately after acquisition with `defer` or `errdefer`. Give
  owning types clear initialization and cleanup operations.
- Use a leak-checking test allocator. Expand nested structures and arrays for
  readability.

## Lean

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
