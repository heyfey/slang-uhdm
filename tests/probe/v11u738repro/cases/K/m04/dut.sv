`define SIG(NAME_) logic NAME_;
module dut (input logic a, input logic b, output logic o);
  `SIG(p)
  logic y;
  `SIG(q)
  logic z;
  assign y = a; assign z = b; assign p = a; assign q = b;
  assign o = y | z | p | q;
endmodule
