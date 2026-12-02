.PHONY: all clean
all:
	rocq compile -Q . SURKV Epistemic.v
	rocq compile -Q . SURKV Evidence.v
	rocq compile -Q . SURKV Knowledge.v
	rocq compile -Q . SURKV Certificates.v
	rocq compile -Q . SURKV Futures.v
	rocq compile -Q . SURKV Revision.v
	rocq compile -Q . SURKV Countermodels.v
	rocq compile -Q . SURKV Audit.v

clean:
	rm -f *.vo *.vos *.vok *.glob .*.aux
