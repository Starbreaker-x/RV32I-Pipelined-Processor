module DE_REG(
input logic [31:0] RD1D, RD2D, PCD, PCPlus4D, ImmExtD,
input logic [4:0] Rs1D, Rs2D, RdD,
input logic RegWriteD, MemWriteD, ALUSrcD, BranchD, reset, FlushE, clk,
input logic [2:0] ResultSrcD, funct3D,
input logic [3:0] ALU_ControlD,
input logic [6:0] OpD,
output logic [31:0] RD1E, RD2E , PCE, PCPlus4E, ImmExtE,
output logic [4:0] Rs1E, Rs2E, RdE,
output logic RegWriteE, MemWriteE, ALUSrcE, BranchE,
output logic [2:0] ResultSrcE, funct3E,
output logic [3:0] ALU_ControlE,
output logic [6:0] OpE);




always_ff @(posedge clk) begin

if(FlushE || reset) begin

 RD1E <= 32'b0;

 RD2E <= 32'b0;

 PCE <= 32'b0;

 PCPlus4E <= 32'b0;

 ImmExtE <= 32'b0;

 Rs1E <= 5'b0;

 Rs2E <= 5'b0;

 RdE <= 5'b0;

 RegWriteE <= 1'b0;

 MemWriteE <= 1'b0;

 ALUSrcE <= 1'b0;

 BranchE <= 1'b0;

 ResultSrcE <= 3'b0;

 funct3E <= 3'b0;

 ALU_ControlE <= 4'b0;

 OpE <= 7'b0;



end
else begin

 RD1E <= RD1D;

 RD2E <= RD2D;

 PCE <= PCD;

 PCPlus4E <= PCPlus4D;

 ImmExtE <= ImmExtD;

 Rs1E <= Rs1D;

 Rs2E <= Rs2D;

 RdE <= RdD;

 RegWriteE <= RegWriteD;

 MemWriteE <= MemWriteD;

 ALUSrcE <= ALUSrcD;

 BranchE <= BranchD;

 ResultSrcE <= ResultSrcD;

 funct3E <= funct3D;

 ALU_ControlE <= ALU_ControlD;

 OpE <= OpD;





end










end






endmodule