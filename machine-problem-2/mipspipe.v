// Incomplete behavioral model of MIPS pipeline

module mipspipe(clock);
   // in_out
   input clock;

   // Instruction opcodes
   parameter LW = 6'b100011, SW = 6'b101011, BEQ = 6'b000100, nop = 32'b00000_100000, ALUop = 6'b0; 
   reg [31:0] PC, // Program counter
	  Regs[0:31],  // Register file
	  IMemory[0:1023], DMemory[0:1023], // Instruction and data memories
              IFIDIR, IDEXA, IDEXB, IDEXIR, EXMEMIR, EXMEMB, // pipeline latches
              EXMEMALUOut, MEMWBValue, MEMWBIR; // pipeline latches

   wire [4:0] IDEXrs, IDEXrt, EXMEMrd, MEMWBrd, MEMWBrt; // fields of pipeline latches
   wire [5:0] EXMEMop, MEMWBop, IDEXop; // opcodes
   wire [31:0] Ain, Bin; // ALU inputs

   // Define fields of pipeline latches
   assign IDEXrs = IDEXIR[25:21]; // rs field
   assign IDEXrt = IDEXIR[20:16]; // rt field
   assign EXMEMrd = EXMEMIR[15:11]; // rd field
   assign MEMWBrd = MEMWBIR[15:11]; // rd field
   assign MEMWBrt = MEMWBIR[20:16]; // rt field -- for loads
   assign EXMEMop = EXMEMIR[31:26]; // opcode
   assign MEMWBop = MEMWBIR[31:26]; // opcode
   assign IDEXop = IDEXIR[31:26]; // opcode

   // Inputs to the ALU come directly from the ID/EX pipeline latches
   assign Ain = IDEXA;
   assign Bin = IDEXB;
   reg [5:0] i; //used to initialize registers
   reg [10:0] j,k; //used to initialize registers

   initial begin
      PC = 0;
      IFIDIR = nop; 
      IDEXIR = nop; 
      EXMEMIR = nop; 
      MEMWBIR = nop; // no-ops placed in pipeline latches
      // INSERT INSTRUCTIONS HERE
      for (i=0;i<=31;i=i+1) Regs[i] = i; // initialize registers
      // Example instructions
      // IMemory[0] = 32'h8c210003; // lw $r1, 3[$r1]   // Loads the value in data memory at 3[$r1] into $r1
      // IMemory[1] = 32'hac020000; // sw $r2, 0[$r0]   // puts value in $r2 into data memory at address in $r0
      // IMemory[2] = 32'h00642820; // add $r5 = $r3 + $r4
      /****************** WITH NOPS **********************/
      IMemory[0] = nop;
      IMemory[1] = nop;
      IMemory[2] = nop;
      IMemory[3] = 32'h00412820; // ADD $r5, $r2, $r1  // adds r2 and r1 stores in r5
      IMemory[4] = nop; 	 // Hazard prevention
      IMemory[5] = nop; 	 // Hazard prevention
      IMemory[6] = nop; 	 // Hazard prevention
      IMemory[7] = nop; 	 // Hazard prevention
      IMemory[8] = nop; 	 // Hazard prevention
      IMemory[9] = 32'h8ca30004; // LW $3, 4($5)
      IMemory[10] = nop; 	 // Hazard prevention
      IMemory[11] = nop; 	 // Hazard prevention
      IMemory[12] = nop; 	 // Hazard prevention
      IMemory[13] = nop; 	 // Hazard prevention
      IMemory[14] = nop; 	 // Hazard prevention
      IMemory[15] = 32'h8c420000; // LW $2, 0($2)
      IMemory[16] = nop; 	 // Hazard prevention
      IMemory[17] = nop; 	 // Hazard prevention
      IMemory[18] = nop; 	 // Hazard prevention
      IMemory[19] = nop; 	 // Hazard prevention
      IMemory[20] = nop; 	 // Hazard prevention
      IMemory[21] = 32'h00a31825; // OR $3, $5, $3
      IMemory[22] = nop; 	 // Hazard prevention
      IMemory[23] = nop; 	 // Hazard prevention
      IMemory[24] = nop; 	 // Hazard prevention
      IMemory[25] = nop; 	 // Hazard prevention
      IMemory[26] = nop; 	 // Hazard prevention
      IMemory[27] = 32'haca30000; // SW $3, 0($5)
      /******************************************************/
      /****************** WITHOUT NOPS **********************/
//      IMemory[0] = 32'h00412820; // ADD $r5, $r2, $r1  // adds r2 and r1 stores in r5
//      IMemory[1] = 32'h8ca30004; // LW $3, 4($5)
//      IMemory[2] = 32'h8c420000; // LW $2, 0($2)
//      IMemory[3] = 32'h00a31825; // OR $3, $5, $3
//      IMemory[4] = 32'haca30000; // SW $3, 0($5)
      /******************************************************/
      // Data memory goes here
      for (j=28;j<=1023;j=j+1) IMemory[j] = nop; // Initialize rest of the instructions to nop
      // DMemory[0] = 32'h00000000; // All 0's
      // DMemory[1] = 32'hffffffff; // All 1's
      DMemory[0] = 0;
      DMemory[1] = 0;
      DMemory[2] = 32'hfffffff0;
      DMemory[3] = 0;
      DMemory[4] = 0;
      DMemory[5] = 0;
      DMemory[6] = 0;
      DMemory[7] = 32'hffffffff;
      for (k=8;k<=1023;k=k+1) DMemory[k] = 0; // Zero out the data memory
   end
   
   always @ (posedge clock) 
   begin
      // FETCH: Fetch instruction & update PC
      IFIDIR <= IMemory[PC>>2]; // Accounts for the fact that our IMemory is word sized and not byte sized
	  PC <= PC + 4;
    
      // DECODE: Read registers 
      IDEXA <= Regs[IFIDIR[25:21]]; 
      IDEXB <= Regs[IFIDIR[20:16]]; // get two registers
      IDEXIR <= IFIDIR; // pass along IR
      
      // EX: Address calculation or ALU operation
      if ((IDEXop==LW) |(IDEXop==SW)) // address calculation
         EXMEMALUOut <= IDEXA +{{16{IDEXIR[15]}}, IDEXIR[15:0]};
      else if (IDEXop==ALUop) begin // ALU operation
         case (IDEXIR[5:0]) // R-type instruction
           32: EXMEMALUOut <= Ain + Bin; // add operation
	   37: EXMEMALUOut <= Ain | Bin; // OR operation
           default: ; // other R-type operations [to be implemented]
         endcase
      end
   
      EXMEMIR <= IDEXIR; EXMEMB <= IDEXB; //pass along the IR & B
   
      // MEM 
      if (EXMEMop==ALUop) MEMWBValue <= EXMEMALUOut; //pass along ALU result
      else if (EXMEMop == LW) MEMWBValue <= DMemory[EXMEMALUOut]; // load
      else if (EXMEMop == SW) DMemory[EXMEMALUOut] <=EXMEMB; // store
   
      MEMWBIR <= EXMEMIR; //pass along IR
   
      // WB 
      if ((MEMWBop==ALUop) & (MEMWBrd != 0)) // update registers if ALU operation and destination not 0
		Regs[MEMWBrd] <= MEMWBValue; // ALU operation
      else if ((MEMWBop == LW) & (MEMWBrt != 0)) // Update registers if load and destination not 0
		Regs[MEMWBrt] <= MEMWBValue;
    end

endmodule
