# Docker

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
