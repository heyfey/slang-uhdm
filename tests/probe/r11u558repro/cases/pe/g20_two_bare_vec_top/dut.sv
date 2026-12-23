module top(.X1(n), .X2(n), o);
  input [3:0] n;
  output o;
  assign o = ^n;
endmodule
