`timescale 1ns/1ps
module RV32I_tb();

logic clk;
logic reset;

RV32I dut(.clk(clk) , .reset(reset));


task I_Display();

$display("addi x1, x0, 10");
$display("addi x2, x0, 20");
$display("add x3, x1, x2");
$display("sw x3, 0(x0)");
$display("lw x4, 0(x0)");
$display("sub x5, x4, x1");
$display("beq x5, x4, 8");
$display("addi x6, x0, 100");
$display("slli x7, x3, 4");

endtask

task Pipeline_Display();

$display("IF ID EX ME WB");
$display("   IF ID EX ME WB");
$display("         IF ID EX ME WB");
$display("            IF ID EX ME WB");
$display("               IF ID EX ME WB");
$display(" STALL            () () () () ()");
$display("                  IF ID EX ME WB");
$display("                     IF ID EX ME WB");
$display("                        IF ID EX ME WB");


endtask




task check_reg(input logic [4:0] r_num, input logic [31:0] exp, input string name);

if(dut.RegisterFile.Registers[r_num] === exp)
$display("Register %d contains the value: %d , %s passed", r_num, exp, name);
else begin
$display("Register %d contains the value: %d , expected %d,  %s failed", r_num, dut.RegisterFile.Registers[r_num], exp, name);
$finish;
end

endtask






// 100 MHz clock
always #5 clk = ~clk;

initial begin


clk = 0;
reset = 1;

#20 reset = 0;

/* Test 1 
#160
// #cycles = #instructions + Depth of Pipeline -1
// (9 instructions - 1 flush + 1 stall + 2 branch penalty) + 5 - 1 = 11 instructions
// 5 stages
// 11 + 5 - 1 = 15 cycles
// Texe = Tclk * #cycles
// Texe = 10ns * 15 = 150ns
// #160 provides a 20ns buffer



I_Display();
Pipeline_Display();


if(dut.DataMemory.mem[0] === 32'd30)
$display("sw x3, 0(x0) passed");
else begin
$display("Address 0 containes: %d, expected: 30, sw x3, 0(x0) failed ",dut.DataMemory.mem[0] );
$finish;
end


check_reg( .r_num(5'd1), .exp(32'd10), .name("addi x1, x0, 10"));
check_reg( .r_num(5'd2), .exp(32'd20), .name("addi x2, x0, 20"));
check_reg( .r_num(5'd3), .exp(32'd30), .name("add x3, x1, x2"));
check_reg( .r_num(5'd4), .exp(32'd30), .name("lw x4, 0(x0)"));
check_reg( .r_num(5'd5), .exp(32'd20), .name("sub x5, x4, x1"));
check_reg( .r_num(5'd6), .exp(32'd100), .name("addi x6, x0, 100"));
check_reg( .r_num(5'd7), .exp(32'd480), .name("slli x7, x3, 4"));
*/

/*

//R-type test

// #cycles = #instructions + Depth of Pipeline -1
// 12 instructions
// 5 stages
// 12 + 5 - 1 = 16 cycles
// Texe = 10ns * 16 = 160ns
// waiting 180ns for a 20ns buffer

#180

check_reg( .r_num(5'd1), .exp(32'd6), .name("addi x1, x0, 6"));
check_reg( .r_num(5'd2), .exp(32'd7), .name("addi x2, x0, 7"));
check_reg( .r_num(5'd3), .exp(32'd13), .name("add x3, x1, x2"));
check_reg( .r_num(5'd4), .exp(32'd1), .name("sub x4, x2, x1"));
check_reg( .r_num(5'd5), .exp(32'd448), .name("sll x5, x2 , x1"));
check_reg( .r_num(5'd6), .exp(32'd1), .name("slt x6, x1, x2"));
check_reg( .r_num(5'd7), .exp(32'd1), .name("sltu x7, x1, x2"));
check_reg( .r_num(5'd8), .exp(32'd1), .name("xor x8, x1, x2"));
check_reg( .r_num(5'd9), .exp(32'd3), .name("srl x9, x5, x2"));
check_reg( .r_num(5'd10), .exp(32'd3), .name("sra x10, x5, x2"));
check_reg( .r_num(5'd11), .exp(32'd7), .name("or x11, x1, x2"));
check_reg( .r_num(5'd12), .exp(32'd6), .name("and x12, x1, x2"));
$finish;
end
*/

// Load Instructions test

// #cycles = #instructions + Depth of Pipeline -1
// 8 instructions
// 5 stages
// 8 + 5 - 1 = 12 cycles
// Texe = 10ns * 12 = 120ns
// waiting 140 for a 20ns buffer

// #140


// check_reg( .r_num(5'd1), .exp(32'hFFFF_FFFF), .name("lui x1, 0xFFFF  and ori x1, x1, 0xFFF"));

// if(dut.DataMemory.mem[0] === 32'hFFFF_FFFF)
// $display("sw x1, 0(x0) passed");
// else begin
// $display("Address 0 containes: %h, expected: 0xFFFF_FFFF, sw x1, 0(x0) failed ",dut.DataMemory.mem[0] );
// $finish;
// end


// check_reg( .r_num(5'd2), .exp(32'hFFFF_FFFF), .name("lb x2, 0(x0)"));
// check_reg( .r_num(5'd3), .exp(32'hFFFF_FFFF), .name("lh x3, 0(x0)"));
// check_reg( .r_num(5'd4), .exp(32'hFFFF_FFFF), .name("lw x4, 0(x0)"));
// check_reg( .r_num(5'd5), .exp(32'h0000_00FF), .name("lbu x5, 0(x0)"));
// check_reg( .r_num(5'd6), .exp(32'h0000_FFFF), .name("lhu x6, 0(x0)"));
// $finish;



// end


// Store Instructions test

// #cycles = #instructions + Depth of Pipeline -1
// 5 instructions
// 5 stages
// 5 + 5 - 1 = 9 cycles
// Texe = 10ns * 9 = 90ns
// waiting 110 for a 20ns buffer

// #110

// check_reg( .r_num(5'd1), .exp(32'hFFFF_FFFF), .name("lui x1, 0xFFFF  and ori x1, x1, 0xFFF"));


// if(dut.DataMemory.mem[0] === 32'hxxxx_xxFF)
// $display("sw x1, 0(x0) passed");
// else begin
// $display("Address 0 containes: %h, expected: 0xXXXX_XXFF , sw x1, 0(x0) failed ",dut.DataMemory.mem[0] );
// $finish;
// end



// if(dut.DataMemory.mem[1] === 32'hxxxx_FFFF)
// $display("sw x1, 4(x0) passed");
// else begin
// $display("Address 4 containes: %h, expected: 0xXXXX_FFFF , sw x1, 4(x0) failed ",dut.DataMemory.mem[1] );
// $finish;
// end



// if(dut.DataMemory.mem[2] === 32'hFFFF_FFFF)
// $display("sw x1, 8(x0) passed");
// else begin
// $display("Address 8 containes: %h, expected: 0xFFFF_FFFF , sw x1, 8(x0) failed ",dut.DataMemory.mem[2] );
// $finish;
// end
// $finish;


// end



 //Immediate Instructions test

// #cycles = #instructions + Depth of Pipeline -1
// 11 instructions
// 5 stages
// 11 + 5 - 1 = 15 cycles
// Texe = 10ns * 15 = 150ns
// waiting 170 for a 20ns buffer

#170


check_reg( .r_num(5'd1), .exp(32'd5), .name("addi x1, x0, 5"));
check_reg( .r_num(5'd2), .exp(32'd20), .name("slli x2, x1, 2"));
check_reg( .r_num(5'd3), .exp(32'd0), .name("slti x3, x1, -10"));
check_reg( .r_num(5'd4), .exp(32'd1), .name("sltiu x4, x1, -10"));
check_reg( .r_num(5'd5), .exp(32'd2), .name("xori x5, x1, 7"));
check_reg( .r_num(5'd6), .exp(32'd1), .name("srli x6, x1, 2"));
check_reg( .r_num(5'd7), .exp(32'd1), .name("srai x7, x1, 2"));
check_reg( .r_num(5'd8), .exp(32'd7), .name("ori x8, x1, 7"));
check_reg( .r_num(5'd9), .exp(32'd5), .name("andi x9, x1, 5"));
check_reg( .r_num(5'd10), .exp(32'h0000_8024), .name("auipc x10, 8"));
check_reg( .r_num(5'd11), .exp(32'hFFFF_F000), .name("lui x11, 0xFFFFF"));
$finish;
end


endmodule