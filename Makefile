# Makefile para compilação do artigo LaTeX

MAIN = Paper
TEX = xelatex
BIB = bibtex

all: $(MAIN).pdf

$(MAIN).pdf: $(MAIN).tex
	$(TEX) $(MAIN).tex
	$(BIB) $(MAIN)
	$(TEX) $(MAIN).tex
	$(TEX) $(MAIN).tex

force:
	$(TEX) $(MAIN).tex
	$(BIB) $(MAIN)
	$(TEX) $(MAIN).tex
	$(TEX) $(MAIN).tex

clean:
	rm -f *.aux *.log *.out *.bbl *.blg *.toc *.lof *.lot

cleanall: clean
	rm -f $(MAIN).pdf

.PHONY: all clean cleanall
