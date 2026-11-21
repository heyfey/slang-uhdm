package p1;
  parameter logic [1:0] C0 = 2'b01;
  parameter logic [3:0] X = {C0, 2'b10};
  parameter logic [3:0] Y = {2{C0}};
endpackage
module dut #(parameter logic [3:0] P = p1::X, parameter logic [3:0] Q = p1::Y) (output logic [3:0] q, output logic [3:0] r);
  assign q = P;
  assign r = Q;
endmodule
