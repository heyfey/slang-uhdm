module top(.b(a), .a(b), o);
  input [3:0] a;
  input [1:0] b;
  output o;
  assign o = ^a ^ ^b;
endmodule
