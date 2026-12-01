`include "Igualdade.v"
module desigualdade (a, b, s);
    input  [7:0] a, b;
    output s;
    wire igual;
    igualdade ig1 (.a(a), .b(b), .s(igual));
    assign s = ~igual;
endmodule