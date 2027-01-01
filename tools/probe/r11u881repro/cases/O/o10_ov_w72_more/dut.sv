module top;
  sub #(.P('1)) u10();
  sub #(.P(4294967296)) u11();
  sub #(.P('0)) u12();
  sub #(.P(72'hFFFFFFFFFFFFFFFFFF)) u13();
  sub #(.P(72'b100000000000000000000000000000000000000000000000000000000000000000000001)) u14();
  sub #(.P(72'd1180591620717411303424)) u15();
  sub #(.P(72'o7)) u16();
  sub #(.P(72'hx5)) u17();
endmodule

module sub;
  parameter [71:0] P = 72'h0;
endmodule
