module top(.a(b), c, .d({e, f}));
  input [1:0] b;
  input c;
  output e, f;
  assign e = c;
  assign f = ^b;
endmodule
