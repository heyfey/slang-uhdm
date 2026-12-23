package pk; typedef logic T; endpackage
module top(input logic a, output logic y);
  import pk::*;
  T t [2];
  assign t[0] = a;
  assign y = t[0];
endmodule
