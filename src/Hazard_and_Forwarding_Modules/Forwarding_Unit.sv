module FU(
input logic [4:0] Rs1E,Rs2E,RdM,RdW,
input logic RegWriteM, RegWriteW,
output logic [1:0] ForwardAE, ForwardBE
);


always_comb begin

 //ForwardAE logic   
if( ((Rs1E == RdM) && RegWriteM)  && (Rs1E != 5'b0) )
ForwardAE = 2'b10;
else if ( ((Rs1E == RdW) & RegWriteW) && (Rs1E != 5'b0) )
ForwardAE = 2'b01;
else
ForwardAE = 2'b00;

//ForwardBE logic

if( ((Rs2E == RdM) && RegWriteM)  && (Rs2E != 5'b0) )
ForwardBE = 2'b10;
else if ( ((Rs2E == RdW) && RegWriteW) && (Rs2E != 5'b0) )
ForwardBE = 2'b01;
else
ForwardBE = 2'b00;

end










endmodule