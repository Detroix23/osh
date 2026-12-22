# Execute the module `project`.
exec project="osh" +args="":
  opam exec -- dune exec {{project}} {{args}}

# Execute the module `test_{project}`.
test project:
  opam exec -- dune exec test_{{project}}

# Build with `dune`.
build:
  opam exec -- dune build

# Check icons integrety.
check:
  @echo "Checking icons with 'nerdfix' in directories 'src', 'lib'."
  nerdfix check lib/* src/*

#Build a release binary for `project`. Binary will be copied to `dist`.
release project: && check
  opam exec -- dune build --profile release src/{{project}}.exe
  cp _build/default/src/{{project}}.exe dist/{{project}}_$(uname -m).exe
 
