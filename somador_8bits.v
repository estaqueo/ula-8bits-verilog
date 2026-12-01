`include "meio_soma.v"
`include "somador_completo.v"

module calculo_8bits (a,b,sum);
    input  [7:0] a, b;
    output [8:0] sum;
    wire [6:0] carry;

    meio_soma    s1(.a(a[0]), .b(b[0]), .sum(sum[0]), .carry(carry[0]));
    full_somador s2(.a(a[1]), .b(b[1]), .carry_in(carry[0]), .sum(sum[1]), .carry_out(carry[1]));
    full_somador s3(.a(a[2]), .b(b[2]), .carry_in(carry[1]), .sum(sum[2]), .carry_out(carry[2]));
    full_somador s4(.a(a[3]), .b(b[3]), .carry_in(carry[2]), .sum(sum[3]), .carry_out(carry[3]));
    full_somador s5(.a(a[4]), .b(b[4]), .carry_in(carry[3]), .sum(sum[4]), .carry_out(carry[4]));
    full_somador s6(.a(a[5]), .b(b[5]), .carry_in(carry[4]), .sum(sum[5]), .carry_out(carry[5]));
    full_somador s7(.a(a[6]), .b(b[6]), .carry_in(carry[5]), .sum(sum[6]), .carry_out(carry[6]));
    full_somador s8(.a(a[7]), .b(b[7]), .carry_in(carry[6]), .sum(sum[7]), .carry_out(sum[8]));
endmodule