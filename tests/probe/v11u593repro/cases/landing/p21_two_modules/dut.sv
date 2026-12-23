program p(input logic i, output logic o);
assign o = i;
endprogram
module m1;
logic a, b, c;
p u1(a, b);
p u2(b, c);
endmodule
module m2;
logic x, y;
p u3(x, y);
endmodule
module top;
m1 i1();
m2 i2();
endmodule
