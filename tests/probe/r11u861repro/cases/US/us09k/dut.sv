module sub;
  logic [7:0] a;
endmodule
module top;
  sub u();
  initial $dumpvars(1, top.u.a, u);
endmodule
