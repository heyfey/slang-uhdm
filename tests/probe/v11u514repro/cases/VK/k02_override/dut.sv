module m #(type T = int) (output T o);
  assign o = '0;
endmodule
module top;
  logic [3:0] a;
  int b;
  m #(.T(logic [3:0])) u1(a);
  m u2(b);
endmodule
