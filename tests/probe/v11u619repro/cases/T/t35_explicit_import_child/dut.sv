package p; localparam int unsigned N = 1024; localparam int unsigned W = $clog2(N); endpackage
module child (input logic [9:0] a, output logic [9:0] o);
  import p::W;
  typedef logic [W-1:0] t_t;
  t_t x;
  assign x = a; assign o = x;
endmodule
module top(input logic [9:0] a, output logic [9:0] o);
  child u(.a(a), .o(o));
endmodule
