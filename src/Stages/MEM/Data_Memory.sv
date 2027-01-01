module DM(input logic [31:0] A, WD, input logic clk, WE, input logic [6:0] Op, input logic [2:0] funct3, output logic [31:0] RD);

/*  A: The address
    WD: Write Data
    clk: The clock
    WE: Write Enable
    RD: Output
    
    */

logic [31:0] mem [0:255];

always_ff @( posedge clk) begin
     if(WE) begin
        if( Op == 7'd35) begin
           
            case(funct3)

            3'b010: mem[A/4] <= WD; // sw

            3'b001: mem[A/4][15:0] <= WD[15:0]; //sh

            3'b000: mem[A/4][7:0] <= WD[7:0]; //sb


        endcase

        end
        else 
        mem[A/4] <= WD;

    

     end
     

end

always_comb begin

      if(Op == 7'd3) begin
                     
                        case( funct3 )


                            3'b000: RD <= { {24{mem[A/4][7]}} , mem[A/4][7:0] }; // lb

                            3'b001: RD <= { {16{mem[A/4][15]}} , mem[A/4][15:0] }; // lh

                            3'b010: RD <= mem[A/4]; // lw

                            3'b100: RD <= { {24{1'b0}} , mem[A/4][7:0] }; // lbu

                            3'b101: RD <= { {16{1'b0}} , mem[A/4][15:0] }; // lhu

                            default ;


                        endcase

                    
                    end
                    else
                    RD <= mem[A/4];
end

endmodule