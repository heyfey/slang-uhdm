`define SIG(NAME_) logic s_``NAME_;
module dut (input logic a, input logic b, output logic o);
  logic y;
  `SIG(m)
  logic z;
  `SIG(k)
  logic w;
  assign y = a; assign z = b; assign w = a ^ b;
  assign s_m = a; assign s_k = b;
  assign o = y | z | w | s_m | s_k;
endmodule
