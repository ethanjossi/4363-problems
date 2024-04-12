all: compile run

compile:
	iverilog test_mipspipe.v -o MIPSPIPE

run:
	vvp MIPSPIPE

view:
	gtkwave MIPSAlu.vcd

clean:
	rm -f MIPSALU MIPSALu.vcd
