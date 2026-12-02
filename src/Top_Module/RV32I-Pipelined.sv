module RV32I(input logic reset, clk);












/*Modules for each stage*/


/* Instructiong Fetch (IF)*/

IM InstructionMemory( .A() , .RD() ); 

PC ProgramCounter( .PCNextF() , .clk() , .reset() , .StallF() , .PCF() );

PC_Mux PC_Multiplexer( .PCPlus4() , .PCTarget() , .PCSrc() , .PCNextF() );

PCPlus4 PCPlus4_Adder( .PCF() , .PCPlus4() );



/* IF/ID Pipeline Register */

FD_REG IF_ID(
.clk() , .reset() , .StallD() , .FlushD() ,
.InstrF() , .PCPlus4F() , .PCF() ,

.InstrD() , .PCPlus4D(), .PCD() );



/* Instruction Decode (ID)*/

ALU_Decoder ALU_Decode( .Op_5(), .funct7_5() , .ALUOp() , .funct3(), .ALU_Control() );

Main_Decoder Main_Decode( .Op() , .RegWrite() , .ALUSrc(), .MemWrite() , .ResultSrc() , .Branch(), .ImmSrc(), .ALUOp() );

CU ControlUnit( .Op(), .funct3() , .funct7_5() , .ALUSrc() , .ResultSrc() , .MemWrite(), .RegWrite(), .ImmSrc(), .ALU_Control());

Extend ExtendUnit( .Instr(), .ImmSrc(), .ImmExt() );

//Technically in WB as well, will copy a comment of this line so it can live in WB section too
Reg_File RegisterFile( .A1(), .A2(), .A3(), .WD3() , .WE3() , .clk() , .Op(), .funct3() , .RD1() , .RD2() );




/* ID/EX Pipeline Register */ 

DE_REG ID_EX( 
.RD1D() , .RD2D() , .PCD() , .PCPlus4D(), .ImmExtD() ,
.Rs1D(), .Rs2D(), .RdD(),
.RegWriteD(), .MemWriteD(), .ALUSrcD(), .BranchD(), .reset(), .FlushE,
.ResultSrcD(), .funct3D(),
.ALU_ControlD(),
.OpD(),

.RD1E(), .RD2E(), .PCE(), .PCPlus4E(), .ImmExtE(),
.Rs1E(), .Rs2E(), .RdE(),
.RegWriteE(), .MemWriteE(), .ALUSrcE(), .BranchE(),
.ResultSrcE(), .funct3E(),
.ALU_ControlE(),
.OpE() );








/* Execute (EX) */

ALU AritmeticLogicUnit( .A(), .B(), .ALU_Control(), .Result(), .Zero() );

BU BranchUnit( .OpE() , .funct3E() , .BranchE(), .ZeroE() , .ALUResultlsbE() , .PCSrcE(), .PCTSrcE() );

FWA_Mux FWA_Multiplexer( .RD1E() , .ResultW() , .ALUResultM(), .ForwardAE(), .SrcAE() );

FWB_MUX FWB_Multiplexer( .RD2E() , .ResultW() , .ALUResultM(), .ForwardBE(), .WriteDataE() );

PCTarget PCTarget_Adder( .PC() , .ImmExt() , .PCTarget() );

PCT_Mux PCTarget_Multiplexer( .rs1() , .PC() , .PCTSrc() , .Result() );

SrcB_Mux SrcB_Multiplexer( .RD2() , .ImmExt() , .ALUSrc(), .SrcB() );




/* EX/MEM Pipeline Register*/

EM_REG EX_MEM(
.ALUResultE(), .WriteDataE(), .PCPlus4E(), .ImmExtE() , .PCTargetE(),
.RdE(),
.RegWriteE(), .MemWriteE(), .reset(),
.ResultSrcE(),

.ALUResultM(), .WriteDataM(), .PCPlus4M(), .ImmExtM(), .PCTargetM(),
.RdM(),
.RegWriteM(), .MemWriteM(),
.ResultSrcM()
);






/* Memory Access (ME) */


DM DataMemory( .A() , .WD() , .clk() , .WE() , .Op() , .funct3() , .RD() );



/* MEM/WB Pipeline Register*/

MW_REG MEM_WB(
 .ALUResultM(), .WriteDataM(), .PCPlus4M(), .ImmExtM(), .PCTargetM(), .ReadDataM(),
 .RdM(),
 .RegWriteM(), .reset(),
 .ResultSrcM(),

 .ALUResultW(), .WriteDataW(), .PCPlus4W(), .ImmExtW(), .PCTargetW(), .ReadDataW(),
 .RdW(),
 .RegWriteW(),
 .ResultSrcW() );





/* Write Back (WB) */

//Reg_File RegisterFile( .A1(), .A2(), .A3(), .WD3() , .WE3() , .clk() , .Op(), .funct3() , .RD1() , .RD2() ); here in spirit

Result_Mux Result_Multiplexer( .ALUResult(), .RD() , .ImmExt() , .PCPlus4() , .PCTarget() , .ResultSrc() , .Result() );




/* Forwarding Unit */

FU ForwardingUnit(
.Rs1E(),.Rs2E(),.RdM(),.RdW(),
.RegWriteM(), .RegWriteW(),

.ForwardAE(), .ForwardBE()
);

/* Hazard Unit */

HU HazardUnit(
 .Rs1D(), .Rs2D(), .RdE(),
 .ResultSrcE(),
 .PCSrcE(),
 .StallF(), .StallD(), .FlushD(), .FlushE()
);




endmodule