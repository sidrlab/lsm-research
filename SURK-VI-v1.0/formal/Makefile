SOURCES := $(filter %.v,$(shell cat _CoqProject))

.PHONY: all clean
all:
	set -e; for source in $(SOURCES); do rocq compile -Q . SURKVI "$$source"; done

clean:
	rm -f *.vo *.vos *.vok *.glob .*.aux
