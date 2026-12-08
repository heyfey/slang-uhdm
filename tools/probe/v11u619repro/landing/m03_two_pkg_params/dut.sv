package p; localparam int unsigned N = 1024; localparam int unsigned W = $clog2(N); localparam int unsigned V = 4; endpackage
module dut import p::*; (input logic [31:0] a, output logic [31:0] o);
  typedef logic [W+V-1:0] t_t; t_t x; assign x = a[13:0];
  assign o = a;
endmodule
