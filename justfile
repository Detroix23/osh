# Execute the given `{project}`.
exec project="osh":
  opam exec -- dune exec {{project}}

# Test the module `test_{project}`.
test project:
  opam exec -- dune exec test_{{project}}

# Build with `dune`.
build:
  opam exec -- dune build
