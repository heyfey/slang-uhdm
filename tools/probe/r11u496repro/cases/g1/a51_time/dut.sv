package p1;
  parameter logic [1:0] C0 = 2'b01;
  parameter time X = {C0, 62'h0};
endpackage
module dut (input logic [63:0] i, output logic o);
  import p1::*;
  assign o = (i == X);
endmodule
