module BU( input logic [6:0] OpE,
input logic [2:0] funct3E,
input logic BranchE, ZeroE, ALUResultlsbE,
output logic PCSrcE, PCTSrcE);



always_comb begin

//Encodings of PCSrcE for B-type instructions, jal , and Jalr

  


if(BranchE === 1'b1) begin
if( OpE == 99 )    begin
case(funct3E)

3'b000:  PCSrcE = ZeroE ? 1'b1 : 1'b0;        //beq

3'b001:  PCSrcE = ZeroE ? 1'b0 : 1'b1;        //bne

3'b100:  PCSrcE = ALUResultlsbE ? 1'b1 : 1'b0;   //blt

3'b101:  PCSrcE = ALUResultlsbE ? 1'b0 : 1'b1;   //bge

3'b110:  PCSrcE = ALUResultlsbE ? 1'b1 : 1'b0;   //bltu

3'b111:  PCSrcE = ALUResultlsbE ? 1'b0 : 1'b1;   //bgeu

default: PCSrcE = 1'b0;

endcase

end
else
    PCSrcE = 1'b1;
end else
  PCSrcE = 1'b0;


if( OpE == 32'd103)
 PCTSrcE = 1'b0;
 else
 PCTSrcE = 1'b1;
end






endmodule