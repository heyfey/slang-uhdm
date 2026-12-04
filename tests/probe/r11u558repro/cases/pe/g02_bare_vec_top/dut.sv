module top(.a(b), d);
  input [3:0] b;
  output d;
  assign d = ^b;
endmodule
