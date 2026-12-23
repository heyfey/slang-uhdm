package p1;
  parameter logic [1:0] C0 = 2'b01;
  parameter logic [4:0] X = {C0, {3{1'b1}}};
endpackage
module dut (input logic [4:0] i, output logic o);
  assign o = (i == p1::X);
endmodule
