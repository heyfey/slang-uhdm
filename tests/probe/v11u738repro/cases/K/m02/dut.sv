`define TWO(A_, B_) logic A_; logic B_;
module dut (input logic a, input logic b, output logic o);
  logic y;
  `TWO(p, q)
  logic z;
  assign y = a; assign z = b; assign p = a; assign q = b;
  assign o = y | z | p | q;
endmodule
