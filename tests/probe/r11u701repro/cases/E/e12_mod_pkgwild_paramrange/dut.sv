package pk; parameter int W = 4; typedef logic [W-1:0] T; endpackage
module top(input logic [3:0] a, output logic [3:0] y);
  import pk::*;
  T t [2];
  assign t[0] = a;
  assign y = t[0];
endmodule
