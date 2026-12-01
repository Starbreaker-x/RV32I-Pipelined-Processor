module PC_Mux(input [31:0] PCPlus4, PCTarget, input logic PCSrc, output logic [31:0] PCNextF);

assign PCNextF = PCSrc ? PCTarget : PCPlus4;

endmodule