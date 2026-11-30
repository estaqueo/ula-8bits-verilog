// ULA de 8 bits
// op: 000 soma | 001 sub | 010 mult | 011 AND | 100 NOT A | 101 XOR | 110 igual | 111 diferente

// Soma: A + B
module add8 (
    input  [7:0] a, b,
    output [7:0] s,
    output       cout,  // vai-um
    output       ovf    // overflow com sinal
);
    assign {cout, s} = a + b;
    assign ovf = (a[7] == b[7]) && (s[7] != a[7]);    // sinais iguais -> resultado com sinal oposto
endmodule

// Subtracao: A - B = A + ~B + 1 (complemento de dois)
module sub8 (
    input  [7:0] a, b,
    output [7:0] s,
    output       cout,  // 1 = sem emprestimo (A >= B)
    output       ovf    // overflow com sinal
);
    wire [7:0] nb = ~b;                               // inverte B (8 bits)
    assign {cout, s} = a + nb + 1;
    assign ovf = (a[7] != b[7]) && (s[7] != a[7]);    // sinais diferentes -> resultado com sinal de B
endmodule

// Multiplicacao: guarda os 8 bits de baixo
module mult8 (
    input  [7:0] a, b,
    output [7:0] p
);
    wire [15:0] full = a * b;
    assign p = full[7:0];
endmodule

// Igualdade: XNOR bit a bit + AND dos 8 bits
module eq8 (
    input  [7:0] a, b,
    output       eq
);
    assign eq = &(~(a ^ b));
endmodule

// ULA: op escolhe o resultado (mux), que e registrado na borda de subida do clock
module ula8 (
    input            clk,              // clock
    input            rst,              // reset sincrono: zera as saidas
    input      [7:0] a, b,
    input      [2:0] op,
    output reg [7:0] y,
    output reg       carry, overflow,  // so em soma/sub
    output reg       zero              // 1 se y = 0
);
    reg [7:0] y_c;                     // resultado combinacional (antes do registrador)
    reg       c_c, v_c;
    wire [7:0] s_add, s_sub, s_mul;
    wire c_add, v_add, c_sub, v_sub, igual;

    // Registrador de entrada (flip-flops D): guarda A, B e op
    // na borda de subida e mantem ate a proxima borda
    reg [7:0] a_r, b_r;
    reg [2:0] op_r;

    always @(posedge clk) begin
        if (rst) begin
            a_r <= 8'b0; b_r <= 8'b0; op_r <= 3'b0;
        end else begin
            a_r  <= a;
            b_r  <= b;
            op_r <= op;
        end
    end

    add8 u_add (
        .a(a_r),
        .b(b_r),
        .s(s_add),
        .cout(c_add),
        .ovf(v_add));

    sub8 u_sub (
        .a(a_r),
        .b(b_r),
        .s(s_sub),
        .cout(c_sub),
        .ovf(v_sub));

    mult8 u_mul (
        .a(a_r),
        .b(b_r),
        .p(s_mul));

    eq8 u_eq  (
        .a(a_r),
        .b(b_r),
        .eq(igual));

    // Mux combinacional (usa os valores guardados)
    always @(*) begin
        c_c = 1'b0;
        v_c = 1'b0;
        case (op_r)
            3'b000: begin y_c = s_add; c_c = c_add; v_c = v_add; end
            3'b001: begin y_c = s_sub; c_c = c_sub; v_c = v_sub; end
            3'b010: y_c = s_mul;
            3'b011: y_c = a_r & b_r;
            3'b100: y_c = ~a_r;
            3'b101: y_c = a_r ^ b_r;
            3'b110: y_c = {7'b0, igual};
            3'b111: y_c = {7'b0, ~igual};   // desigualdade = NOT igualdade
            default: y_c = 8'b0;
        endcase
    end

    // Registrador de saida: atualiza na borda de subida do clock
    always @(posedge clk) begin
        if (rst) begin
            y <= 8'b0; carry <= 1'b0; overflow <= 1'b0; zero <= 1'b0;
        end else begin
            y        <= y_c;
            carry    <= c_c;
            overflow <= v_c;
            zero     <= (y_c == 8'b0);
        end
    end
endmodule
