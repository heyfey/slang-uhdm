module top(.a({b, c}), d);
  input [1:0] b, c;
  output d;
  assign d = ^b ^ ^c;
endmodule
