package p1;
  parameter logic [7:0] X = {4'hA, 4'(3)};
endpackage
module dut (input logic [7:0] i, output logic o);
  import p1::*;
  assign o = (i == X);
endmodule
