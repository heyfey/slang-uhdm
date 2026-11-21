package p1;
  parameter byte X = {4'h1, 4'h2};
endpackage
module dut (input logic [7:0] i, output logic o);
  import p1::*;
  assign o = (i == X);
endmodule
