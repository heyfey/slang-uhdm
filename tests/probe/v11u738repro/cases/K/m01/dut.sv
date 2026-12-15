`include "inc.svh"
module dut (input logic a, input logic b, output logic o);
  `SIG(x)
  logic z;
  assign x = a; assign z = b;
  assign o = x | z;
endmodule
