`define DQ logic q; assign q = 1'b0;
module dut (input logic a, input logic b, output logic o);
  logic y;
  `DQ
  logic z;
  assign y = a;
  assign z = a | b | q | y;
  assign o = z;
endmodule
