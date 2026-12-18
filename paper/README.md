# The maximum sixth Sombor index at fixed order

[Read the paper](main.pdf) or [inspect the source](main.tex).

The six-page paper includes the theorem and extremizers, a six-vertex illustration, the full proof, a mapping to the seven Lean statements, the AI disclosure and references. All figures use TikZ within the source.

## Rebuild

Run the following inside this directory with a standard TeX Live installation. The published PDF used TeX Live 2025, pdfLaTeX, Latin Modern, AMS fonts, geometry, amsmath, amssymb, booktabs, xcolor, fancyhdr, microtype, TikZ and hyperref. The two passes resolve bookmarks and cross-references. Shell escape is unnecessary.

```sh
pdflatex -no-shell-escape -interaction=nonstopmode -halt-on-error main.tex
pdflatex -no-shell-escape -interaction=nonstopmode -halt-on-error main.tex
```

The output is `main.pdf`. Different fonts, TeX versions, timestamps and document identifiers can change the bytes of a rebuild. The integer optimization and equality cases are proved in Lean. The diagram and the rounded numerical table are illustrations.
