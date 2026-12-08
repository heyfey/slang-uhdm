package p; localparam int unsigned N = 1024; localparam int unsigned W = $clog2(N); endpackage
module dut import p::*; (input logic [9:0] a, output logic [9:0] o);
  typedef logic [W-1:0] t_t;
  typedef logic [N/128-1:0] u_t;
  t_t x; u_t y;
  assign x = a; assign y = a[7:0]; assign o = x;
endmodule
