module sub(input a, output y);
  not #(2.5) n0 (y, a);
endmodule
module top(input a, c, output y, z);
  sub u1(a, y);
  sub u2(c, z);
endmodule
