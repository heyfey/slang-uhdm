package p; localparam int unsigned N = 1024; localparam int unsigned W = $clog2(N); endpackage
module child import p::*; (input logic [9:0] a, output logic [9:0] o);
  typedef logic [W-1:0] t_t;
  assign o = a;
endmodule
module top(input logic [9:0] a, output logic [9:0] o);
  child u(.a(a), .o(o));
endmodule
