package pk; typedef logic [3:0] T; endpackage
module sub(input logic [3:0] a, output logic [3:0] y);
  import pk::*;
  T t [2];
  assign t[0] = a;
  assign y = t[0];
endmodule
module top(input logic [3:0] a, output logic [3:0] y, z);
  sub u1(a, y);
  sub u2(a, z);
endmodule
