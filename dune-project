(lang dune 3.25)

(name osh)

(generate_opam_files true)

(source
 (github Detroix23/osh))

(authors "Detroix23 <detroix23@gmail.com>")

(license LICENSE)

(package
 (name osh)
 (synopsis "OCaml shell tools.")
 (description "A longer description for OCaml shell tools.")
 (tags
  ("shell" "linux"))
 (depends 
  (ocaml (>= 5.0.0))
  dune 
  (ocaml-lsp-server :with-dev-setup)
 )

)

; See the complete stanza docs at https://dune.readthedocs.io/en/stable/reference/dune-project/index.html
