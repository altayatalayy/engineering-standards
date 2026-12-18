# Zig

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
