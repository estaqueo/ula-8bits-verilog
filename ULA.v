`include "somador_8bits.v"
`include "subtrators_8bits.v"
`include "multiplicador.v"
`include "and.v"
`include "not.v"
`include "xor_8bits.v"
`include "desigualdade.v"
`include "MUX.v"
`include "flipflop_8b.v"

module ULA (clk, A, B, op, Y, carry, overflow, zero);
    input clk;
    input [7:0] A, B;
    input [2:0] op;
    output [7:0] Y;
    output carry, overflow, zero;

    wire [7:0] NUM_A, NUM_B, op_reg, R, flags;
    wire[2:0] OP;
    wire [8:0] res_soma, res_sub;
    wire [15:0] res_multi;
    wire [7:0] res_and, res_not, res_xor, res_igual;
    wire res_dif, eh_soma, eh_sub, c, v, z;
    // c = carry - v = Overflow - z = zero

    // operações
    calculo_8bits   S3  (.a(A), .b(B), .sum(res_soma));
    subtrator_8bits S4  (.a(A), .b(B), .diff(res_sub));
    mult8           S5  (.num_a(A), .num_b(B), .R(res_multi));
    and_8bits       S6  (.a(A), .b(B), .s(res_and));
    not_8bits       S7  (.a(A), .s(res_not));
    xor_8bits       S8  (.a(A), .b(B), .s(res_xor));
    igualdade       S9  (.a(A), .b(B), .s(res_igual));
    desigualdade    S10 (.a(A), .b(B), .s(res_dif));

    MUX s11(
        .I0(res_soma[7:0]), .I1(res_sub[7:0]), .I2(res_multi[7:0]),
        .I3(res_and), .I4(res_not), .I5(res_xor), .I6(res_igual), .I7({7'b0, res_dif}),
        .s0(op[0]), .s1(op[1]), .s2(op[2]), .Y(R)
    );

    assign eh_soma = ~op[2] & ~op[1] & ~op[0];
    assign eh_sub  = ~op[2] & ~op[1] &  op[0];

    //flags
    assign c = (eh_soma & res_soma[8]) | (eh_sub & ~res_sub[8]);
    assign v = (eh_soma & ~(A[7] ^ B[7]) & (R[7] ^ A[7])) | 
               (eh_sub  &  (A[7] ^ B[7]) & (R[7] ^ A[7])); 
    assign z = ~|R;

    // registradores de saída
    registrador_8b S12 (.le(clk), .d(R), .q(Y));
    registrador_8b S13 (.le(clk), .d({5'b0, c, v, z}), .q(flags));

    assign carry    = flags[2];
    assign overflow = flags[1];
    assign zero     = flags[0];
endmodule