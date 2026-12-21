.PHONY: all clean

Inputs := ${wildcard *.ly}
Outputs := ${Inputs:.ly=.pdf} ${Inputs:.ly=.midi}
Build_Files := ${Inputs:.ly=.build}

all: ${Outputs}

clean:
	rm -f ${Outputs} ${Build_Files}

%.build: %.ly
	lilypond $^
	touch $@

%.pdf: %.build
	touch $@

%.midi: %.build
	touch $@
