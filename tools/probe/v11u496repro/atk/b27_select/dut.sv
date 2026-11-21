package p1;
  parameter logic [1:0] C0 = 2'b01;
  parameter logic [7:0] X = {C0, 6'h2a};
endpackage
module dut (output logic a, output logic [2:0] b, output logic [1:0] c);
  import p1::*;
  assign a = X[1];
  assign b = p1::X[5:3];
  assign c = X[7-:2];
endmodule
