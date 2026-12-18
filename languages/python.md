# Python

- Use precise annotations that match runtime behavior. Avoid unnecessary casts,
  broad unions and `Any`. Use generics when they capture a real relationship
  between types.
- Use `Literal` for fixed values, `TypedDict` for known dictionary shapes and
  `Path` for paths. Choose concrete collection types when their behavior
  matters.
- Keep parsed arguments typed. Validate external data before using it.
- Raise exceptions for exceptional failures. Reserve `Never` as a return type
  for functions that cannot return normally.
