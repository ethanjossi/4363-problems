//
// Test bench for the mipspipe
// Boram Lee
//
  
`include "mipspipe_mp3.v"
  
module test_mipspipe;
  
  reg clock;
  reg [3:0] clock_cycle;

// instantiate pipeline module
  mipspipe_mp3 u_mipspipe_mp3(clock);
 
// initialize clock and cycle counter 
  initial begin
    clock = 0;
    clock_cycle=4'h0;
    #160  $finish;
  end
  
// 10 unit clock cycle
  always 
    #5 clock = ~clock;

  always @(posedge clock)
     begin
       clock_cycle=clock_cycle+1;
     end


// display contents of pipeline latches at the end of each clock cycle
  always @(negedge clock) 
     begin
     $display("\n\nclock cycle = %d",clock_cycle," (time = %1.0t)",$time);
     $display("IF/ID registers\n\t IF/ID.PC+4 = %h, IF/ID.IR = %h \n", u_mipspipe_mp3.PC, u_mipspipe_mp3.IFIDIR); 
     $display("ID/EX registers\n\t ID/EX.rs = %d, ID/EX.rt = %d",u_mipspipe_mp3.IDEXrs,u_mipspipe_mp3.IDEXrt,"\n\t ID/EX.A = %h, ID/EX.B = %h",u_mipspipe_mp3.IDEXA,u_mipspipe_mp3.IDEXB);
     $display("\t ID/EX.op = %h\n",u_mipspipe_mp3.IDEXop);
     $display("EX/MEM registers\n\t EX/MEM.rs = %d, EX/MEM.rt = %d",u_mipspipe_mp3.IDEXrs,u_mipspipe_mp3.IDEXrt,"\n\t EX/MEM.ALUOut = %h, EX/MEM.ALUout = %h",u_mipspipe_mp3.EXMEMALUOut,u_mipspipe_mp3.EXMEMB);
     $display("\t EX/MEM.op = %h\n",u_mipspipe_mp3.EXMEMop);
     $display("\t EX/MEM.Ain = %h\n",u_mipspipe_mp3.Ain);
     $display("\t EX/MEM.Bin = %h\n",u_mipspipe_mp3.Bin);
     $display("MEM/WB registers\n\t MEM/WB.rd = %d, MEM/WB.rt = %d",u_mipspipe_mp3.MEMWBrd,u_mipspipe_mp3.MEMWBrt,"\n\t MEM/WB.value = %h",u_mipspipe_mp3.MEMWBValue);
     $display("\t EX/MEM.op = %h\n",u_mipspipe_mp3.MEMWBop);
     $display("Register outputs:");
     $display("R0: %h\t", u_mipspipe_mp3.Regs[0]);
     $display("R1: %h\t", u_mipspipe_mp3.Regs[1]);
     $display("R2: %h\t", u_mipspipe_mp3.Regs[2]);
     $display("R3: %h\t", u_mipspipe_mp3.Regs[3]);
     $display("R4: %h\n", u_mipspipe_mp3.Regs[4]);

     $display("R5: %h\t", u_mipspipe_mp3.Regs[5]);
     $display("R6: %h\t", u_mipspipe_mp3.Regs[6]);
     $display("R7: %h\t", u_mipspipe_mp3.Regs[7]);
     $display("R8: %h\t", u_mipspipe_mp3.Regs[8]);
     $display("R9: %h\n", u_mipspipe_mp3.Regs[9]);

     $display("R10: %h\t", u_mipspipe_mp3.Regs[10]);
     $display("R11: %h\t", u_mipspipe_mp3.Regs[11]);
     $display("R12: %h\t", u_mipspipe_mp3.Regs[12]);
     $display("R13: %h\t", u_mipspipe_mp3.Regs[13]);
     $display("R14: %h\n", u_mipspipe_mp3.Regs[14]);

     $display("DMemory[0]: %h", u_mipspipe_mp3.DMemory[0]);
     $display("DMemory[1]: %h", u_mipspipe_mp3.DMemory[1]);
     $display("DMemory[2]: %h", u_mipspipe_mp3.DMemory[2]);
     $display("DMemory[3]: %h", u_mipspipe_mp3.DMemory[3]);
     $display("DMemory[4]: %h", u_mipspipe_mp3.DMemory[4]);
     $display("MEMWBop: %h", u_mipspipe_mp3.MEMWBop);
     end
      
// log to a vcd (variable change dump) file
   initial
      begin
      $dumpfile("test_mipspipe.vcd");
      $dumpvars;
   end

endmodule
