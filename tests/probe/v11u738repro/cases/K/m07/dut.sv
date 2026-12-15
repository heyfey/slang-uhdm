`define SIG(NAME_) logic NAME_;
module dut (input logic a, input logic b, output logic o);
  logic y; `SIG(x) logic z;
  assign y = a; assign z = b; assign x = a;
  assign o = y | z | x;
endmodule
