package p1;
  parameter logic [1:0] C0 = 2'b01;
  parameter logic [71:0] X = {C0, 70'h1};
endpackage
module dut (input logic [71:0] i, output logic o);
  import p1::*;
  assign o = (i == X);
endmodule
