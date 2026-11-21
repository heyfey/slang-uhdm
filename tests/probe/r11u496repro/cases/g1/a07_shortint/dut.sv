package p1;
  parameter shortint X = {8'h1, 8'h2};
endpackage
module dut (input logic [15:0] i, output logic o);
  import p1::*;
  assign o = (i == X);
endmodule
