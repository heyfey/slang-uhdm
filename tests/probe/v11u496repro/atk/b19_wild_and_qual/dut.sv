package p1;
  parameter logic [1:0] C0 = 2'b01;
  parameter logic [3:0] X = {C0, 2'b11};
endpackage
module dut (input logic [3:0] i, output logic a, output logic b);
  import p1::*;
  assign a = (i == X);
  assign b = (i == p1::X);
endmodule
