package p;
  parameter signed K = -2;
endpackage
module dut(input logic signed [7:0] a, output logic signed [15:0] y);
  assign y = a + p::K;
endmodule
