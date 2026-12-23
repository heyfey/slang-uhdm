package p1;
  parameter bit signed [7:0] C0 = 8'sh7f;
  parameter bit signed [7:0] X = {C0[3:0], 4'hc};
endpackage
module dut (input logic signed [7:0] i, output logic o);
  import p1::*;
  assign o = (i < X);
endmodule
