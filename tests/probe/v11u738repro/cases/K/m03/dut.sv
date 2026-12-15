`define I(N_) int N_;
module dut (input logic a, input logic b, output logic o);
  logic y;
  `I(p)
  logic z;
  assign y = a; assign z = b; assign p = 1;
  assign o = y | z;
endmodule
