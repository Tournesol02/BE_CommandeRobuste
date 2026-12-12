SVG=$(wildcard images/*/*.svg images/*.svg)
PUML=$(wildcard uml/*.puml)
TEX=$(wildcard *.tex)
STY=$(wildcard charte_graphique_INSA/*.sty)

all: rapport

rapport: svg puml rapport.pdf

%.pdf: %.tex $(TEX) $(PUML) $(SVG) $(STY) # prise en compte des modifs dans les fichiers inclus
	pdflatex -shell-escape "$<"
	biber rapport
	pdflatex -shell-escape "$<"
	pdflatex -shell-escape "$<"
	rm -f *.aux
	rm -f *.log
	rm -f *.toc
	rm -f *.out
	rm -f *.blg

svg: $(SVG:.svg=.pdf)
puml: $(PUML:.puml=.pdf)

%.pdf: %.svg
	inkscape --export-filename="$@" "$<"

%.svg: %.puml
	plantuml -tsvg "$<"

clean:
	rm -f rapport.pdf
	rm -f images/*.pdf
	rm -f uml/*.pdf uml/*.svg
	rm -f charte_graphique_INSA/V*.pdf
	rm -f *.aux *.log *.toc *.out *.bbl *.bcf *.run.xml
	rm -f *.fls *.fdb_latexmk *.synctex.gz
	rm -rf _minted-rapport
