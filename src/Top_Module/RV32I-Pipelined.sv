module RV32I(input logic reset, clk);





/* Wires */

    // IF
    logic [31:0] PCNextF, PCF, PCPlus4F, InstrF;

    // ID
    logic [31:0] InstrD, PCD, PCPlus4D;
    logic [31:0] RD1D, RD2D, ImmExtD;
    logic        RegWriteD, MemWriteD, ALUSrcD, BranchD;
    logic [2:0]  ResultSrcD, ImmSrcD;
    logic [3:0]  ALU_ControlD;

    

    // EX
    logic [31:0] RD1E, RD2E, PCE, PCPlus4E, ImmExtE;
    logic [4:0]  Rs1E, Rs2E, RdE;
    logic        RegWriteE, MemWriteE, ALUSrcE, BranchE;
    logic [2:0]  ResultSrcE, funct3E;
    logic [3:0]  ALU_ControlE;
    logic [6:0]  OpE;

    logic [31:0] SrcAE, SrcBE, WriteDataE, ALUResultE;
    logic [31:0] PCTMuxOutE, PCTargetE;
    logic        PCTSrcE, PCSrcE, ZeroE;

    // MEM
    logic [31:0] ALUResultM, WriteDataM, PCPlus4M, ImmExtM, PCTargetM;
    logic [4:0]  RdM;
    logic        RegWriteM, MemWriteM;
    logic [2:0]  ResultSrcM;
    logic [31:0] ReadDataM;

    // WB
    logic [31:0] ALUResultW, ReadDataW, PCPlus4W, ImmExtW, PCTargetW;
    logic [4:0]  RdW;
    logic        RegWriteW;
    logic [2:0]  ResultSrcW;
    logic [31:0] ResultW;

    // Hazard Unit and Forwarding Unit
    logic        StallF, StallD, FlushD, FlushE;
    logic [1:0]  ForwardAE, ForwardBE;








/*Modules for each stage*/


    

/* Instructiong Fetch (IF)*/

IM InstructionMemory( .A(PCF) , .RD(InstrF) ); 

PC ProgramCounter( .PCNextF(PCNextF) , .clk(clk) , .reset(reset) , .StallF(StallF) , .PCF(PCF) );

PC_Mux PC_Multiplexer( .PCPlus4(PCPlus4F) , .PCTarget(PCTargetE) , .PCSrc(PCSrcE) , .PCNextF(PCNextF) );

PCPlus4 PCPlus4_Adder( .PCF(PCF) , .PCPlus4(PCPlus4F) );



/* IF/ID Pipeline Register */

FD_REG IF_ID(
.clk(clk) , .reset(reset) , .StallD(StallD) , .FlushD(FlushD) ,
.InstrF(InstrF) , .PCPlus4F(PCPlus4F) , .PCF(PCF) ,

.InstrD(InstrD) , .PCPlus4D(PCPlus4D), .PCD(PCD) );



/* Instruction Decode (ID)*/


CU ControlUnit( .Op(InstrD[6:0]), .funct3(InstrD[14:12]) , .funct7_5(InstrD[30]) , .ALUSrc(ALUSrcD) , .ResultSrc(ResultSrcD) , .MemWrite(MemWriteD), .RegWrite(RegWriteD), .ImmSrc(ImmSrcD), .ALU_Control(ALU_ControlD));

Extend ExtendUnit( .Instr(InstrD), .ImmSrc(ImmSrcD), .ImmExt(ImmExtD) );

//Technically in WB as well, will copy a comment of this line so it can live in WB section too
Reg_File RegisterFile( .A1(InstrD[19:15]), .A2(InstrD[24:20]), .A3(InstrD[11:7]), .WD3(RdW) , .WE3(RegWriteW) , .clk(clk) , .Op(InstrD[6:0]), .funct3(InstrD[14:12]) , .RD1(RD1D) , .RD2(RD2D) );




/* ID/EX Pipeline Register */ 

DE_REG ID_EX( 
.RD1D(RD1D) , .RD2D(RD2D) , .PCD(PCD) , .PCPlus4D(PCPlus4D), .ImmExtD(ImmExtD) ,
.Rs1D(InstrD[19:15]), .Rs2D(InstrD[24:20]), .RdD(InstrD[11:7]),
.RegWriteD(RegWriteD), .MemWriteD(MemWriteD), .ALUSrcD(ALUSrcD), .BranchD(BranchD), .reset(reset), .FlushE(FlushE),
.ResultSrcD(ResultSrcD), .funct3D(InstrD[14:12]),
.ALU_ControlD(ALU_ControlD),
.OpD(InstrD[6:0]),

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


/* Forwarding Unit and Hazard Unit are combinational and live outsided the pipeline*/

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