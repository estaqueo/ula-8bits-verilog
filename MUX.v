module MUX (I0, I1, I2, I3, I4, I5, I6, I7, s0, s1, s2, Y);
    input  [7:0] I0, I1, I2, I3, I4, I5, I6, I7;
    input        s0, s1, s2;
    output [7:0] Y;

    assign Y = ({8{~s2 & ~s1 & ~s0}} & I0) |
               ({8{~s2 & ~s1 &  s0}} & I1) |
               ({8{~s2 &  s1 & ~s0}} & I2) |
               ({8{~s2 &  s1 &  s0}} & I3) |
               ({8{ s2 & ~s1 & ~s0}} & I4) |
               ({8{ s2 & ~s1 &  s0}} & I5) |
               ({8{ s2 &  s1 & ~s0}} & I6) |
               ({8{ s2 &  s1 &  s0}} & I7);
endmodule