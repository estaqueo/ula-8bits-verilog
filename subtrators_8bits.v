`include "subtrator_meio.v"
`include "subtrator_completo.v"

module subtrator_8bits (a, b, diff);
    input  [7:0] a, b;
    output [8:0] diff;
    wire [6:0] borrow;

    meio_subtrador s1 (.a(a[0]), .b(b[0]), .diff(diff[0]), .borrow(borrow[0]));
    full_subtrador s2 (.a(a[1]), .b(b[1]), .borrow_in(borrow[0]), .diff(diff[1]), .borrow_out(borrow[1]));
    full_subtrador s3 (.a(a[2]), .b(b[2]), .borrow_in(borrow[1]), .diff(diff[2]), .borrow_out(borrow[2]));
    full_subtrador s4 (.a(a[3]), .b(b[3]), .borrow_in(borrow[2]), .diff(diff[3]), .borrow_out(borrow[3]));
    full_subtrador s5 (.a(a[4]), .b(b[4]), .borrow_in(borrow[3]), .diff(diff[4]), .borrow_out(borrow[4]));
    full_subtrador s6 (.a(a[5]), .b(b[5]), .borrow_in(borrow[4]), .diff(diff[5]), .borrow_out(borrow[5]));
    full_subtrador s7 (.a(a[6]), .b(b[6]), .borrow_in(borrow[5]), .diff(diff[6]), .borrow_out(borrow[6]));
    full_subtrador s8 (.a(a[7]), .b(b[7]), .borrow_in(borrow[6]), .diff(diff[7]), .borrow_out(diff[8]));
endmodule