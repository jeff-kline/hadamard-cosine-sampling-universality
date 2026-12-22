.PHONY: paper lean
PDFLATEX ?= pdflatex
export SOURCE_DATE_EPOCH = 1797962400
export FORCE_SOURCE_DATE = 1
export TZ = UTC

paper:
	@mkdir -p build
	$(PDFLATEX) -halt-on-error -interaction=batchmode -output-directory=build paper/main.tex
	$(PDFLATEX) -halt-on-error -interaction=batchmode -output-directory=build paper/main.tex
	$(PDFLATEX) -halt-on-error -interaction=batchmode -output-directory=build paper/main.tex
	cp build/main.pdf paper/main.pdf

# Lean 4 formalization: needs elan; downloads the Mathlib cache (several gigabytes).
lean:
	@mkdir -p build
	cd lean && lake exe cache get && bash scripts/build.sh SamplingBP
	cd lean && lake env lean SamplingBPAudit.lean | grep . > ../build/lean-axioms.txt
	cmp build/lean-axioms.txt evidence/lean-axioms.txt && echo "MATCH: Lean axiom report equals evidence/lean-axioms.txt"
