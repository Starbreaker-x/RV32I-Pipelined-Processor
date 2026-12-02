module MW_REG(
input logic [31:0] ALUResultM, WriteDataM, PCPlus4M, ImmExtM, PCTargetM, ReadDataM,
input logic [4:0] RdM,
input logic RegWriteM, reset, clk,
input logic [2:0] ResultSrcM,

output logic [31:0] ALUResultW, WriteDataW, PCPlus4W, ImmExtW, PCTargetW, ReadDataW,
output logic [4:0] RdW,
output logic RegWriteW,
output logic [2:0] ResultSrcW
);



always_ff @(posedge clk) begin


if(reset) begin


ALUResultW <= 32'b0;
WriteDataW <= 32'b0;
PCPlus4W <= 32'b0;
ImmExtW <= 32'b0;
PCTargetW <= 32'b0;
ReadDataW <= 32'b0;
RdW <= 5'b0;
RegWriteW <= 1'b0;
ResultSrcW <= 3'b0;

end
else begin

ALUResultW <= ALUResultM;
WriteDataW <= WriteDataM;
PCPlus4W <= PCPlus4M;
ImmExtW <= ImmExtM;
PCTargetW <= PCTargetM;
ReadDataW <= ReadDataM;
RdW <= RdM;
RegWriteW <= RegWriteM;
ResultSrcW <= ResultSrcM;

end

end


endmodule