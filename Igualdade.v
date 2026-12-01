module igualdade (a, b, s);
    input  [7:0] a, b;
    output reg [7:0] s;

    always @(*)begin 
        if (a == b)
            s = 8'd1;
        else
            s = 8'd0;
    end

endmodule