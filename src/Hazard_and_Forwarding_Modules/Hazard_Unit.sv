module HU(
input logic [4:0] Rs1D, Rs2D, RdE,
input logic [2:0] ResultSrcE,
input logic PCSrcE,
output logic StallF, StallD, FlushD, FlushE
);


logic lwStall;

assign lwStall = (ResultSrcE == 3'b001) && (RdE != 5'b0) && ((Rs1D == RdE) || (Rs2D == RdE));

assign StallF = lwStall;
assign StallD = lwStall;
assign FlushD = PCSrcE;
assign FlushE = lwStall || PCSrcE;


endmodule