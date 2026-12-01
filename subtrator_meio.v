module meio_subtrador (
    input  wire a,
    input  wire b,
    output wire diff,   // Diferença (ou sum)
    output wire borrow  // Empréstimo (ou carry)
);

    assign diff   = a ^ b;  // XOR
    assign borrow = ~a & b; // AND com o 'a' invertido

endmodule