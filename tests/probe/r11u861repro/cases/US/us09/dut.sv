module sub;
  logic [7:0] a;
endmodule
module top;
  sub u();
  initial $my_t(1, top.u.a, u);
endmodule
