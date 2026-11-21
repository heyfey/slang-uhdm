package p1;
  parameter logic [1:0] C0 = 2'b01;
  parameter logic [3:0] X = C0[0] ? {C0, C0} : 4'h2;
endpackage
module dut (input logic [3:0] i, output logic o);
  import p1::*;
  assign o = (i == X);
endmodule
