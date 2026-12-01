

// 8-bit D Flip-Flop Register
module ff_d (clk, d, pr, clr, q, qbar);

    input clk, d, pr, clr;
    output reg q, qbar;

    always @(negedge clk) begin
        if (pr && clr) begin
            q    <= 1'bx;
            qbar <= 1'bx;
        end
        else if (pr) begin
            q    <= 1'b1;
            qbar <= 1'b0;
        end
        else if (clr) begin
            q    <= 1'b0;
            qbar <= 1'b1;
        end
        else begin
            q    <= d;
            qbar <= ~d;
        end
    end

endmodule

// 8-bit Register

module registrador_8b ( le, d, q);

    input le;
    input [7:0] d;
    output wire [7:0] q;

    wire[7:0] qbar;

    genvar i;
    generate
        for (i = 0; i < 8; i = i + 1) begin : registrador
            ff_d ff (
                .clk  (le),
                .d    (d[i]),
                .pr   (1'b0),
                .clr  (1'b0),
                .q    (q[i]),
                .qbar (qbar[i])
            ); 
        end
    endgenerate
endmodule
    