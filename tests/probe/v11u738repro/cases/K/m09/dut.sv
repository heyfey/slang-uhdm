`define DECL logic p, q;
module dut (input logic a, input logic b, output logic o);
  logic y;
  `DECL
  logic z;
  assign y = a; assign z = b; assign p = a; assign q = b;
  assign o = y | z | p | q;
endmodule
