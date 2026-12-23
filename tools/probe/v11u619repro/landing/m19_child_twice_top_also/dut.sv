package p; localparam int unsigned N = 1024; localparam int unsigned W = $clog2(N); localparam int unsigned V = 4; endpackage
module child import p::*; (input logic [9:0] a, output logic [9:0] o);
  typedef logic [W-1:0] t_t;
  t_t x;
  assign x = a; assign o = x;
endmodule
module dut import p::*; (input logic [9:0] a, output logic [9:0] o, output logic [9:0] o2);
  typedef logic [W-1:0] t_t;
  t_t y;
  assign y = a;
  child u1(.a(y), .o(o));
  child u2(.a(a), .o(o2));
endmodule
