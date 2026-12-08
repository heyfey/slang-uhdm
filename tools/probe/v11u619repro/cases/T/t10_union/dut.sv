package p; localparam int unsigned N = 1024; localparam int unsigned W = $clog2(N); endpackage
module dut import p::*; (input logic [9:0] a, output logic [9:0] o);
  typedef union packed { logic [W-1:0] f; bit [W-1:0] g; } u_t;
  u_t x;
  assign x = a; assign o = x;
endmodule
