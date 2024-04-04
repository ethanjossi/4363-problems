`timescale 1ns/100ps
`include "MIPSALU.v"
module test_ALU;
	wire Zero; // Zero condition for the ALU
	wire [31:0] ALUOut; // Output for the ALU
	reg [31:0] A, B; // Register inputs, these are the values we will test
	reg [3:0] ALUctl; // This controls the function of the ALU

	MIPSALU U0(ALUctl, A, B, ALUOut, Zero);

	initial
	begin
		A=32'h7FFF_FFFF;
		B=32'h7FFF_FFFF;
		#10 ALUctl=4'h0;
		#10 ALUctl=4'h1;
		#10 ALUctl=4'h2;
		#10 ALUctl=4'h6;
		$finish(100);
	end
	initial
		$monitor($time, " A = %h", A, " B = %h", B, " ALUOut = %h", ALUOut, " Zero = %b", Zero);
	initial
	begin
		$dumpfile("MIPSAlu.vcd");
		$dumpvars;
	end
endmodule

