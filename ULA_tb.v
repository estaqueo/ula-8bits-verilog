`timescale 1ns/1ns
`include "ULA.v"

module ULA_tb;
    reg        clk;
    reg  [7:0] A, B;
    reg  [2:0] op;
    wire [7:0] Y;
    wire       carry, overflow, zero;

    ULA uut (.clk(clk), .A(A), .B(B), .op(op), .Y(Y), .carry(carry), .overflow(overflow), .zero(zero));

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        $dumpfile("ULA_tb.vcd");
        $dumpvars(0, ULA_tb);

        A = 100; B = 27;  op = 3'b000; #10;  // 127
        A = 200; B = 100; op = 3'b000; #10;  // 44, carry
        A = 127; B = 1;   op = 3'b000; #10;  // 128, overflow
        A = 50;  B = 20;  op = 3'b001; #10;  // 30
        A = 20;  B = 50;  op = 3'b001; #10;  // 226 (-30)
        A = 12;  B = 11;  op = 3'b010; #10;  // 132
        A = 240; B = 60;  op = 3'b011; #10;  // 48
        A = 85;  B = 0;   op = 3'b100; #10;  // 170
        A = 255; B = 15;  op = 3'b101; #10;  // 240
        A = 42;  B = 42;  op = 3'b110; #10;  // 1
        A = 42;  B = 43;  op = 3'b111; #10;  // 1
        #10 $finish;
    end
endmodule