package p; localparam int unsigned N = 1024; localparam int unsigned W = $clog2(N); endpackage
module child import p::*; (input logic [9:0] a, output logic [9:0] o);
  typedef logic [W-1:0] t_t;
  t_t x;
  assign x = a; assign o = x;
endmodule
module mid(input logic [9:0] a, output logic [9:0] o);
  child u(.a(a), .o(o));
endmodule
module top(input logic [9:0] a, output logic [9:0] o1, o2);
  child u1(.a(a), .o(o1));
  mid m(.a(a), .o(o2));
endmodule
