package p1;
  parameter logic [1:0] C0 = 2'b10;
  parameter logic [7:0] X = {{C0, C0}, {1'b0, {1'b1, 2'b01}}};
endpackage
module dut (input logic [7:0] i, output logic o);
  import p1::*;
  assign o = (i != X);
endmodule
