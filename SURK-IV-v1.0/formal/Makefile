.PHONY: all clean
all:
	rocq compile -Q . SURKIV Invariant.v
	rocq compile -Q . SURKIV Factor.v
	rocq compile -Q . SURKIV Families.v
	rocq compile -Q . SURKIV Limits.v
	rocq compile -Q . SURKIV Countermodels.v
	rocq compile -Q . SURKIV Audit.v

clean:
	rm -f *.vo *.vos *.vok *.glob .*.aux
