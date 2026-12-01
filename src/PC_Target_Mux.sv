module PCT_Mux( input logic [31:0] rs1 , input logic [31:0] PC, input logic PCTSrc , output logic [31:0] Result );

//Decides to output the data located at rs1 for jalr instruction or PC to be fed in to the PC_Target Adder






assign Result = PCTSrc ?  PC : rs1 ;

endmodule