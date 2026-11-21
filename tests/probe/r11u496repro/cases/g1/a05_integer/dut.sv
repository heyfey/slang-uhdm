package p1;
  parameter integer X = {16'h3, 16'h4};
endpackage
module dut (input logic [31:0] i, output logic o);
  import p1::*;
  assign o = (i == X);
endmodule
