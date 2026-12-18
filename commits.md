# Commits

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
