module FWA_Mux(input logic [31:0] RD1E, ResultW , ALUResultM , input logic [1:0] ForwardAE, output logic [31:0] SrcAE);


assign SrcAE = ForwardAE[1] ? ALUResultM : (ForwardAE[0] ? ResultW : RD1E );


endmodule