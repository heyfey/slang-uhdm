package p1;
  parameter logic [3:0] A = {2'b01, 2'bx0}, B = {2'b01, 2'b10};
endpackage
module dut (output logic [3:0] a, output logic [3:0] b);
  import p1::*;
  assign a = A;
  assign b = B;
endmodule
