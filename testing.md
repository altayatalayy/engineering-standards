# Testing and CI

- Test observable behavior, public contracts and failure paths. Avoid assertions
  tied to implementation details or incidental defaults.
- Test shared behavior once at its common boundary. Cover each consumer's
  distinct behavior and integration requirements.
- Use focused unit tests for deterministic logic. Use integration tests to
  verify how the project interacts with external tools and services. Leave
  third-party behavior to the dependency's own tests.
- Use small, controlled fixtures. Avoid copying production configuration or
  external content into test expectations.
- Make setup and cleanup explicit and avoid timing assumptions.
- Keep test instructions current. Document manual steps and keep useful logs and
  artifacts.
