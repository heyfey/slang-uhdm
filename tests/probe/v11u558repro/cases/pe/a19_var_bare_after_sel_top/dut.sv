module top(.y(n[1:0]), .z(n), o);
  input [3:0] n;
  output o;
  assign o = ^n;
endmodule
