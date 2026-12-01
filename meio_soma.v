module meio_soma (
    input wire a,
    input wire b,
    output wire sum,
    output wire carry
);
    assign sum   = a ^ b; // Operação XOR para a soma
    assign carry = a & b; // Operação AND simples para o carry (vai-um)

endmodule