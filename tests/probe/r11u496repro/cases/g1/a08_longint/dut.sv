package p1;
  parameter longint X = {32'h1, 32'h2};
endpackage
module dut (input logic [63:0] i, output logic o);
  import p1::*;
  assign o = (i == X);
endmodule
