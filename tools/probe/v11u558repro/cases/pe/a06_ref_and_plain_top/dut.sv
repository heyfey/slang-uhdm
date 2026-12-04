module top(.a(b), b, o);
  input [3:0] b;
  output o;
  assign o = ^b;
endmodule
