package p1;
  parameter int X = {16'h1, 16'h2};
endpackage
module dut (input logic [31:0] i, output logic o);
  import p1::*;
  assign o = (i == X);
endmodule
