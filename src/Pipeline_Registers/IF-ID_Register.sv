module FD_REG(input logic clk, reset, StallD, FlushD, 
input logic [31:0] InstrF, PCPlus4F, PCF,
output logic [32:0] InstrD , PCPlus4D, PCD);



always_ff @(posedge clk) begin


if(FlushD || reset) begin
InstrD <= 32'b0;
PCPlus4D <= 32'b0;
PCD <= 32'b0;
end
else if(!StallD) begin
InstrD <= InstrF;
PCPlus4D <= PCPlus4F;
PCD <= PCF;
end



end







endmodule