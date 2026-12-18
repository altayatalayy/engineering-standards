# Bash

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
