package p1;
  parameter bit [1:0] C0 = 2'b01;
  parameter bit [3:0] X = {C0, 2'b11};
endpackage
module dut (input logic [3:0] i, output logic o);
  import p1::*;
  assign o = (i == X);
endmodule
