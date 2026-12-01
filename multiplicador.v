
module mult8 (num_a, num_b, R);
    input [7:0] num_a, num_b;
    output [15:0] R;
    wire [63:0] p;
    wire [55:0] carry;
    wire [41:0] sum;
// Implementação do multiplicador de 16 bits
    
    // B[0] 
    assign p[0] = num_a[0] & num_b[0];
    assign p[1] = num_a[1] & num_b[0];
    assign p[2] = num_a[2] & num_b[0];
    assign p[3] = num_a[3] & num_b[0];
    assign p[4] = num_a[4] & num_b[0];
    assign p[5] = num_a[5] & num_b[0];
    assign p[6] = num_a[6] & num_b[0];
    assign p[7] = num_a[7] & num_b[0];

    // B[1]
    assign p[8] = num_a[0] & num_b[1];
    assign p[9] = num_a[1] & num_b[1];
    assign p[10] = num_a[2] & num_b[1];
    assign p[11] = num_a[3] & num_b[1];
    assign p[12] = num_a[4] & num_b[1];
    assign p[13] = num_a[5] & num_b[1];
    assign p[14] = num_a[6] & num_b[1];
    assign p[15] = num_a[7] & num_b[1];

    // B[2]
    assign p[16] = num_a[0] & num_b[2];
    assign p[17] = num_a[1] & num_b[2];
    assign p[18] = num_a[2] & num_b[2];
    assign p[19] = num_a[3] & num_b[2];
    assign p[20] = num_a[4] & num_b[2];
    assign p[21] = num_a[5] & num_b[2];
    assign p[22] = num_a[6] & num_b[2];
    assign p[23] = num_a[7] & num_b[2];

    // B[3]
    assign p[24] = num_a[0] & num_b[3];
    assign p[25] = num_a[1] & num_b[3];
    assign p[26] = num_a[2] & num_b[3];
    assign p[27] = num_a[3] & num_b[3];
    assign p[28] = num_a[4] & num_b[3];
    assign p[29] = num_a[5] & num_b[3];
    assign p[30] = num_a[6] & num_b[3];
    assign p[31] = num_a[7] & num_b[3];

    // B[4]
    assign p[32] = num_a[0] & num_b[4];
    assign p[33] = num_a[1] & num_b[4];
    assign p[34] = num_a[2] & num_b[4];
    assign p[35] = num_a[3] & num_b[4];
    assign p[36] = num_a[4] & num_b[4];
    assign p[37] = num_a[5] & num_b[4];
    assign p[38] = num_a[6] & num_b[4];
    assign p[39] = num_a[7] & num_b[4];

    // B[5]
    assign p[40] = num_a[0] & num_b[5];
    assign p[41] = num_a[1] & num_b[5];
    assign p[42] = num_a[2] & num_b[5];
    assign p[43] = num_a[3] & num_b[5];
    assign p[44] = num_a[4] & num_b[5];
    assign p[45] = num_a[5] & num_b[5];
    assign p[46] = num_a[6] & num_b[5];
    assign p[47] = num_a[7] & num_b[5];
    
    // B[6]
    assign p[48] = num_a[0] & num_b[6];
    assign p[49] = num_a[1] & num_b[6];
    assign p[50] = num_a[2] & num_b[6];
    assign p[51] = num_a[3] & num_b[6];
    assign p[52] = num_a[4] & num_b[6];
    assign p[53] = num_a[5] & num_b[6];
    assign p[54] = num_a[6] & num_b[6];
    assign p[55] = num_a[7] & num_b[6];

    // B[7]
    assign p[56] = num_a[0] & num_b[7];
    assign p[57] = num_a[1] & num_b[7];
    assign p[58] = num_a[2] & num_b[7];
    assign p[59] = num_a[3] & num_b[7];
    assign p[60] = num_a[4] & num_b[7];
    assign p[61] = num_a[5] & num_b[7];
    assign p[62] = num_a[6] & num_b[7];
    assign p[63] = num_a[7] & num_b[7];

    // resultado 0
    assign R[0] = p[0];

    // resultado 1
    meio_soma somador1 (.a(p[1]), .b(p[8]), .sum(R[1]), .carry(carry[0]));

    // resultado 2
    full_somador somador2 (.a(p[2]), .b(p[9]), .carry_in(p[16]), .sum(sum[0]), .carry_out(carry[1]));
    meio_soma somador3 (.a(sum[0]), .b(carry[0]), .sum(R[2]), .carry(carry[2]));

    // resultado 3
    full_somador somador4 (.a(p[3]), .b(p[10]), .carry_in(p[17]), .sum(sum[1]), .carry_out(carry[3]));
    full_somador somador5 (.a(sum[1]), .b(p[24]), .carry_in(carry[1]), .sum(sum[2]), .carry_out(carry[4]));
    meio_soma somador6  (.a(sum[2]), .b(carry[2]), .sum(R[3]), .carry(carry[5]));

    // resultado 4
    full_somador somador7 (.a(p[4]), .b(p[11]), .carry_in(p[18]), .sum(sum[3]), .carry_out(carry[6]));
    full_somador somador8 (.a(sum[3]), .b(p[25]), .carry_in(p[32]), .sum(sum[4]), .carry_out(carry[7]));
    full_somador somador9 (.a(sum[4]), .b(carry[3]), .carry_in(carry[4]), .sum(sum[5]), .carry_out(carry[8]));
    meio_soma somador10   (.a(sum[5]), .b(carry[5]), .sum(R[4]), .carry(carry[9]));

    // resultado 5
    full_somador somador11 (.a(p[5]), .b(p[12]), .carry_in(p[19]), .sum(sum[6]), .carry_out(carry[10]));
    full_somador somador12 (.a(sum[6]), .b(p[26]), .carry_in(p[33]), .sum(sum[7]), .carry_out(carry[11]));
    full_somador somador13 (.a(sum[7]), .b(p[40]), .carry_in(carry[6]), .sum(sum[8]), .carry_out(carry[12]));
    full_somador somador14 (.a(sum[8]), .b(carry[7]), .carry_in(carry[8]), .sum(sum[9]), .carry_out(carry[13]));
    meio_soma somador15    (.a(sum[9]), .b(carry[9]), .sum(R[5]), .carry(carry[14]));

    // resultado 6
    full_somador somador16 (.a(p[6]), .b(p[13]), .carry_in(p[20]), .sum(sum[10]), .carry_out(carry[15]));
    full_somador somador17 (.a(sum[10]), .b(p[27]), .carry_in(p[34]), .sum(sum[11]), .carry_out(carry[16]));
    full_somador somador18 (.a(sum[11]), .b(p[41]), .carry_in(p[48]), .sum(sum[12]), .carry_out(carry[17]));
    full_somador somador19 (.a(sum[12]), .b(carry[10]), .carry_in(carry[11]), .sum(sum[13]), .carry_out(carry[18]));
    full_somador somador20 (.a(sum[13]), .b(carry[12]), .carry_in(carry[13]), .sum(sum[14]), .carry_out(carry[19]));
    meio_soma somador21    (.a(sum[14]), .b(carry[14]), .sum(R[6]), .carry(carry[20]));

    // resultado 7
    full_somador somador22 (.a(p[7]), .b(p[14]), .carry_in(p[21]), .sum(sum[15]), .carry_out(carry[21]));
    full_somador somador23 (.a(sum[15]), .b(p[28]), .carry_in(p[35]), .sum(sum[16]), .carry_out(carry[22]));
    full_somador somador24 (.a(sum[16]), .b(p[42]), .carry_in(p[49]), .sum(sum[17]), .carry_out(carry[23]));
    full_somador somador25 (.a(sum[17]), .b(p[56]), .carry_in(carry[15]), .sum(sum[18]), .carry_out(carry[24]));
    full_somador somador26 (.a(sum[18]), .b(carry[16]), .carry_in(carry[17]), .sum(sum[19]), .carry_out(carry[25]));
    full_somador somador27 (.a(sum[19]), .b(carry[18]), .carry_in(carry[19]), .sum(sum[20]), .carry_out(carry[26]));
    meio_soma somador28    (.a(sum[20]), .b(carry[20]), .sum(R[7]), .carry(carry[27]));

    // resultado 8
    full_somador somador29 (.a(p[15]), .b(p[22]), .carry_in(p[29]), .sum(sum[21]), .carry_out(carry[28]));
    full_somador somador30 (.a(sum[21]), .b(p[36]), .carry_in(p[43]), .sum(sum[22]), .carry_out(carry[29]));
    full_somador somador31 (.a(sum[22]), .b(p[50]), .carry_in(p[57]), .sum(sum[23]), .carry_out(carry[30]));
    full_somador somador32 (.a(sum[23]), .b(carry[21]), .carry_in(carry[22]), .sum(sum[24]), .carry_out(carry[31]));
    full_somador somador33 (.a(sum[24]), .b(carry[23]), .carry_in(carry[24]), .sum(sum[25]), .carry_out(carry[32]));
    full_somador somador34 (.a(sum[25]), .b(carry[25]), .carry_in(carry[26]), .sum(sum[26]), .carry_out(carry[33]));
    meio_soma somador35    (.a(sum[26]), .b(carry[27]), .sum(R[8]), .carry(carry[34]));

    // resultado 9
    full_somador somador36 (.a(p[23]), .b(p[30]), .carry_in(p[37]), .sum(sum[27]), .carry_out(carry[35]));
    full_somador somador37 (.a(sum[27]), .b(p[44]), .carry_in(p[51]), .sum(sum[28]), .carry_out(carry[36]));
    full_somador somador38 (.a(sum[28]), .b(p[58]), .carry_in(carry[28]), .sum(sum[29]), .carry_out(carry[37]));
    full_somador somador39 (.a(sum[29]), .b(carry[29]), .carry_in(carry[30]), .sum(sum[30]), .carry_out(carry[38]));
    full_somador somador40 (.a(sum[30]), .b(carry[31]), .carry_in(carry[32]), .sum(sum[31]), .carry_out(carry[39]));
    full_somador somador41 (.a(sum[31]), .b(carry[33]), .carry_in(carry[34]), .sum(R[9]), .carry_out(carry[40]));

    // resultado 10
    full_somador somador42 (.a(p[31]), .b(p[38]), .carry_in(p[45]), .sum(sum[32]), .carry_out(carry[41]));
    full_somador somador43 (.a(sum[32]), .b(p[52]), .carry_in(p[59]), .sum(sum[33]), .carry_out(carry[42]));
    full_somador somador44 (.a(sum[33]), .b(carry[35]), .carry_in(carry[36]), .sum(sum[34]), .carry_out(carry[43]));
    full_somador somador45 (.a(sum[34]), .b(carry[37]), .carry_in(carry[38]), .sum(sum[35]), .carry_out(carry[44]));
    full_somador somador46 (.a(sum[35]), .b(carry[39]), .carry_in(carry[40]), .sum(R[10]), .carry_out(carry[45]));

    // resultado 11
    full_somador somador47 (.a(p[39]), .b(p[46]), .carry_in(p[53]), .sum(sum[36]), .carry_out(carry[46]));
    full_somador somador48 (.a(sum[36]), .b(p[60]), .carry_in(carry[41]), .sum(sum[37]), .carry_out(carry[47]));
    full_somador somador49 (.a(sum[37]), .b(carry[42]), .carry_in(carry[43]), .sum(sum[38]), .carry_out(carry[48]));
    full_somador somador50 (.a(sum[38]), .b(carry[44]), .carry_in(carry[45]), .sum(R[11]), .carry_out(carry[49]));

    // resultado 12
    full_somador somador51 (.a(p[47]), .b(p[54]), .carry_in(p[61]), .sum(sum[39]), .carry_out(carry[50]));
    full_somador somador52 (.a(sum[39]), .b(carry[46]), .carry_in(carry[47]), .sum(sum[40]), .carry_out(carry[51]));
    full_somador somador53 (.a(sum[40]), .b(carry[48]), .carry_in(carry[49]), .sum(R[12]), .carry_out(carry[52]));

    // resultado 13
    full_somador somador54 (.a(p[55]), .b(p[62]), .carry_in(carry[50]), .sum(sum[41]), .carry_out(carry[53]));
    full_somador somador55 (.a(sum[41]), .b(carry[51]), .carry_in(carry[52]), .sum(R[13]), .carry_out(carry[54]));

    // resultado 14
    full_somador somador56 (.a(p[63]), .b(carry[53]), .carry_in(carry[54]), .sum(R[14]), .carry_out(carry[55]));

    // resultado 15
    assign R[15] = carry[55];

endmodule