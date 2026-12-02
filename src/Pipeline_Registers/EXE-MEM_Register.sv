module EM_REG(
input logic [31:0] ALUResultE, WriteDataE, PCPlus4E, ImmExtE, PCTargetE,
input logic [4:0] RdE,
input logic RegWriteE, MemWriteE, reset, clk
input logic [2:0] ResultSrcE,
input logic [6:0] OpE,
input logic [2:0] funct3E,
output logic [31:0] ALUResultM, WriteDataM, PCPlus4M, ImmExtM, PCTargetM,
output logic [4:0] RdM,
output logic RegWriteM, MemWriteM,
output logic [2:0] ResultSrcM,
output logic [6:0] OpM,
output logic [2:0] funct3M
);


always_ff @(posedge clk) begin

if(reset) begin

ALUResultM <= 32'b0;
WriteDataM <= 32'b0;
PCPlus4M <= 32'b0;
ImmExtM <= 32'b0;
PCTargetM <= 32'b0;
RdM <= 5'b0;
RegWriteM <= 1'b0;
MemWriteM <= 1'b0;
ResultSrcM <= 3'b0;
OpM <= 7'b0;
funct3M <= 3'b0;



end
else begin

ALUResultM <= ALUResultE;
WriteDataM <= WriteDataE;
PCPlus4M <= PCPlus4E;
ImmExtM <= ImmExtE;
PCTargetM <= PCTargetE;
RdM <= RdE;
RegWriteM <= RegWriteE;
MemWriteM <= MemWriteE;
ResultSrcM <= ResultSrcE;
OpM <= OpE;
funct3M <= funct3E;



end



end









endmodule