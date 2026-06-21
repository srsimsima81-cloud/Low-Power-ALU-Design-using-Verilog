`timescale 1ns/1ps

module alu_tb;

parameter WIDTH = 8;

reg enable;
reg [WIDTH-1:0] A;
reg [WIDTH-1:0] B;
reg [3:0] opcode;

wire [WIDTH-1:0] result;
wire carry;
wire overflow;
wire zero;
wire negative;

low_power_alu #(WIDTH) DUT(
    .enable(enable),
    .A(A),
    .B(B),
    .opcode(opcode),
    .result(result),
    .carry(carry),
    .overflow(overflow),
    .zero(zero),
    .negative(negative)
);

initial begin

    $dumpfile("alu.vcd");
    $dumpvars(0, alu_tb);

    enable = 1;

    A=20; B=10; opcode=4'b0000; #10;
    A=20; B=10; opcode=4'b0001; #10;
    A=8'hAA; B=8'h55; opcode=4'b0010; #10;
    A=8'hAA; B=8'h55; opcode=4'b0011; #10;
    A=8'hAA; B=8'h55; opcode=4'b0100; #10;
    A=8'hAA; opcode=4'b0101; #10;
    A=8'd4; opcode=4'b0110; #10;
    A=8'd16; opcode=4'b0111; #10;
    A=8'd99; opcode=4'b1000; #10;
    A=8'd99; opcode=4'b1001; #10;
    A=8'd50; B=8'd50; opcode=4'b1010; #10;

    enable = 0;
    A=8'd255;
    B=8'd255;
    opcode=4'b0000;
    #10;

    $finish;

end

endmodule