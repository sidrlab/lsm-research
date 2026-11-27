.PHONY: all clean
all:
	@set -eu; if command -v rocq >/dev/null 2>&1; then set -- rocq compile; elif command -v coqc >/dev/null 2>&1; then set -- coqc; else echo 'Rocq/Coq compiler not installed' >&2; exit 127; fi; for f in Reconstruction Behavior Countermodels Audit; do "$$@" -Q . SURK "$$f.v"; done
clean:
	rm -f *.vo *.vos *.vok *.glob .*.aux
