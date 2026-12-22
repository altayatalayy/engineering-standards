# Engineering standards

Shared guidelines for engineers and coding agents. Start with
[AGENTS.md](AGENTS.md) to find the guides relevant to your task.

Keep the directory together so the links resolve. Pin a Git revision when
sharing these standards across environments.

## Development

Run `nix develop --command pre-commit install` once per checkout to enable
the Git hook. Run `nix flake check` to check Markdown, Nix and the hook
configuration manually. Use `nix develop` to run individual tools.
