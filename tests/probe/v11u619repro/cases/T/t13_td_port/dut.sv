package p; localparam int unsigned N = 1024; localparam int unsigned W = $clog2(N); endpackage
module dut import p::*; (input logic [9:0] a, output logic [9:0] o);
  typedef logic [W-1:0] t_t;
  sub u(.a(a), .o(o));
endmodule
module sub import p::*; (input logic [W-1:0] a, output logic [W-1:0] o);
  typedef logic [W-1:0] t_t;
  t_t x;
  assign x = a; assign o = x;
endmodule
