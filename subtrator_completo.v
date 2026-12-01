module full_subtrador (
    input  wire a,
    input  wire b,
    input  wire borrow_in,
    output wire diff,        // Diferença (S = A ^ B ^ Cin)
    output wire borrow_out   // Empréstimo (Cout = ~A*B + ~A*Cin + B*Cin)
);

    assign diff       = a ^ b ^ borrow_in;
    assign borrow_out = (~a & b) | (~a & borrow_in) | (b & borrow_in);

endmodule