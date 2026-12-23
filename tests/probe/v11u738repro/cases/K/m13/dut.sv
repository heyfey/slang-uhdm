`define SIG(NAME_) logic NAME_;
module dut (input logic a, input logic b, output logic o);
  logic z;
  `SIG(x)
  assign x = a; assign z = b;
  assign o = x | z;
endmodule
