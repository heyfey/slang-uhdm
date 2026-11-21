package p1;
  parameter logic [1:0] C0 = 2'b01;
  parameter logic [3:0] X = {C0, 2'b11};
  parameter logic [3:0] Y = X;
endpackage
module dut (input logic [3:0] i, output logic o);
  assign o = (i == p1::Y);
endmodule
