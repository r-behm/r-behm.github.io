;; -*- lexical-binding: t; -*-

(TeX-add-style-hook
 "refs"
 (lambda ()
   (LaTeX-add-bibitems
    "flanagan1993"
    "might-anf"
    "soup"))
 '(or :bibtex :latex))

