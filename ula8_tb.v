// Testbench da ULA com clock
`timescale 1ns/1ps

module ula8_tb;
    reg        clk, rst;           // clock e reset
    reg  [7:0] a, b;               // entradas (tb controla)
    reg  [2:0] op;
    wire [7:0] y;                  // saidas (ULA controla)
    wire carry, overflow, zero;

    ula8 dut (
        .clk(clk),
        .rst(rst),
        .a(a),
        .b(b),
        .op(op),
        .y(y),
        .carry(carry),
        .overflow(overflow),
        .zero(zero));

    // Clock de periodo 10 ns (100 MHz)
    initial clk = 0;
    always #5 clk = ~clk;

    // Aplica um caso, espera a borda de subida e imprime
    task caso(input [7:0] ta, tb, input [2:0] top);
        begin
            a = ta; b = tb; op = top;
            @(posedge clk);        // 1a borda: guarda A, B e op
            @(posedge clk); #1;    // 2a borda: guarda o resultado; #1 para ler o valor novo
            $display("op=%b A=%3d B=%3d -> Y=%3d (%b) C=%b V=%b Z=%b",
                     op, a, b, y, y, carry, overflow, zero);
        end
    endtask

    initial begin
        $dumpfile("ula8.vcd");     // ondas para o GTKWave
        $dumpvars(0, ula8_tb);

        // Reset por 2 ciclos
        rst = 1; a = 0; b = 0; op = 0;
        @(posedge clk); @(posedge clk); #1;
        rst = 0;

        // Casos dirigidos
        caso(8'd100, 8'd27,  3'b000);  // 127
        caso(8'd200, 8'd100, 3'b000);  // carry
        caso(8'd127, 8'd1,   3'b000);  // overflow
        caso(8'd50,  8'd20,  3'b001);  // 30
        caso(8'd20,  8'd50,  3'b001);  // -30
        caso(8'd12,  8'd11,  3'b010);  // 132
        caso(8'hF0,  8'h3C,  3'b011);  // 0x30
        caso(8'h55,  8'h00,  3'b100);  // 0xAA
        caso(8'hFF,  8'h0F,  3'b101);  // 0xF0
        caso(8'd42,  8'd42,  3'b110);  // 1
        caso(8'd42,  8'd43,  3'b111);  // 1
    end

    initial begin
        #250 $finish;   // encerra em 250 ns
    end
endmodule
