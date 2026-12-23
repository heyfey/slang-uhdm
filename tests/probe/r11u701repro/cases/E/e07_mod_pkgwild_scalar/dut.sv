package pk; typedef logic [3:0] T; endpackage
module top(input logic [3:0] a, output logic [3:0] y);
  import pk::*;
  T t;
  assign t = a;
  assign y = t;
endmodule
