CN = pre-cn
EN = pre-en
TEX = xelatex -interaction=nonstopmode -halt-on-error

.PHONY: all cn en clean

all: cn en

cn: $(CN).pdf

en: $(EN).pdf

$(CN).pdf: $(CN).tex pre.bib jitpptthesis-cn.cls
	$(TEX) $(CN)
	bibtex $(CN)
	$(TEX) $(CN)
	$(TEX) $(CN)

$(EN).pdf: $(EN).tex pre.bib jitpptthesis-en.cls
	$(TEX) $(EN)
	bibtex $(EN)
	$(TEX) $(EN)
	$(TEX) $(EN)

clean:
	-@rm -f *~ *.aux *.bbl *.bcf *.blg *.dvi *.fdb_latexmk *.fls *.fmt *.fot
	-@rm -f *.lof *.log *.lot *.nav *.out *.run.xml *.snm *.synctex.gz *.toc *.vrb *.xdv

