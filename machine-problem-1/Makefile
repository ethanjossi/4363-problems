all: compile run view

compile:
	iverilog mp1.v -o MIPSALU

run:
	vvp MIPSALU

view:
	gtkwave MIPSAlu.vcd

clean:
	rm -f MIPSALU MIPSALu.vcd
