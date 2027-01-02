typedef logic signed [3:0] rc_t;
module t(input [3:0] a, output o);
  Test u(.rc(a), .o(o));
endmodule
module Test(input rc_t rc, output o);
  assign o = rc[0];
endmodule
