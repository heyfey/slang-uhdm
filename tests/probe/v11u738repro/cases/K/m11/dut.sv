`define T logic
module dut (input logic a, input logic b, output logic o);
  `T x;
  logic z;
  assign x = a; assign z = b;
  assign o = x | z;
endmodule
