package p; localparam int unsigned N = 1024; localparam int unsigned W = $clog2(N); endpackage
module child import p::*; #(parameter int M = 2) (input logic [15:0] a, output logic [15:0] o);
  typedef logic [W+M-1:0] t_t;
  t_t x;
  assign x = a; assign o = x;
endmodule
module top(input logic [15:0] a, output logic [15:0] o1, o2);
  child #(.M(3)) u1(.a(a), .o(o1));
  child #(.M(5)) u2(.a(a), .o(o2));
endmodule
