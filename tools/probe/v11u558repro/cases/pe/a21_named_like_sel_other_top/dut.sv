module top(.b(a[1:0]), .a(b), o);
  input [3:0] a;
  input b;
  output o;
  assign o = ^a ^ b;
endmodule
