# Execute the given `project`.
exec project:
  opam exec -- dune exec {{project}}

# Build with `dune`.
build:
  opam exec -- dune build
