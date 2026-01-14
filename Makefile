#
# File:   lecturenotes.mak
# Author: Adam Lewis
# Purpose:
# Build lectures notes for a single module
#
# Tools for building latex
PANDOC = pandoc
TEMPLATELOC =$(HOME)/teaching/asu/template
RM = rm -f
.PHONY: all mostlyclean clean

%.html: %.md 
	$(PANDOC) \
		--katex \
		--mathjax \
		--from markdown+tex_math_single_backslash \
		--to html5+smart \
		--template=$(TEMPLATELOC)/template \
		--css="$(TEMPLATELOC)/css/theme.css" \
		--css="$(TEMPLATELOC)/css/skylighting-solarized-theme.css" \
		--lua-filter="$(TEMPLATELOC)/columns.lua" \
    --embed-resources --standalone \
		--output $@ \
		"$?"

# Targets

all: Module01PartA.html Module01PartB.html Module01PartC.html

release: all mostlyclean

Module01PartA.html: Module01PartA.md

Module01PartB.html: Module01PartB.md

Module01PartC.html: Module01PartC.md

Module01PartD.html: Module01PartD.md

Module01PartE.html: Module01PartE.md

Module01PartF.html: Module01PartF.md

Module01PartG.html: Module01PartG.md

# Clean targets
mostlyclean:

clean: mostlyclean
	rm -rf *.html
