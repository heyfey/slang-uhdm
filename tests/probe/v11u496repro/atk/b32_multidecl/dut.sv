package p1;
  localparam logic [3:0] A = {2'b01, 2'b10}, B = 4'h3, C = {B[1:0], A[1:0]};
endpackage
module dut (output logic [3:0] a, output logic [3:0] c);
  import p1::*;
  assign a = A;
  assign c = C;
endmodule
