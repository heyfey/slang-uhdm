`define MX $max
module dut (input logic [3:0] a, output int o, output logic [3:0] p);
  localparam int Q = 3;
  assign o = Q; assign p = a;
endmodule
