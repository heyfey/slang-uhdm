package p1;
  parameter logic [1:0] C0 = 2'b01;
  parameter logic [5:0] X = {2{C0, 1'b1}};
endpackage
module dut (input logic [5:0] i, output logic o, output logic p);
  import p1::*;
  assign o = (i == X);
  assign p = (i == p1::X);
endmodule
