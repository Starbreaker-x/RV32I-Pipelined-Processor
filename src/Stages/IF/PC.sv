
 module PC(input logic [31:0] PCNextF, input logic clk, reset, StallF, output logic [31:0] PCF);

    always_ff @( posedge clk) begin
      if(reset)
      PCF = 32'd0;
      else if (!StallF)
       PCF <= PCNextF;
      
    end

 endmodule