module FWB_MUX(input logic [31:0] RD2E, ResultW , ALUResultM , input logic [1:0] ForwardBE, output logic [31:0] WriteDataE);



assign WriteDataE = ForwardBE[1] ? ALUResultM : (ForwardBE[0] ?  ResultW : RD2E);




endmodule