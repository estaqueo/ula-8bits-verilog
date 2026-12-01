module full_somador (
    input  wire a,          // Operando A
    input  wire b,          // Operando B
    input  wire carry_in,   // Vem-um (Carry In)
    output wire sum,        // Soma (S)
    output wire carry_out   // Vai-um (Carry Out)
);

    // Expressões lógicas do Somador Completo
    assign sum       = a ^ b ^ carry_in;
    assign carry_out = (a & b) | (a & carry_in) | (b & carry_in);

endmodule