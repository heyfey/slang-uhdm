package p; localparam int unsigned N = 1024; localparam int unsigned W = $clog2(N); endpackage
module child import p::*; #(parameter int M = 2) (input logic [11:0] a, output logic [11:0] o);
  typedef logic [W-1:0] t_t;
  t_t x;
  assign x = a[9:0];
  assign o = {2'b0, x} + M;
endmodule
module dut (input logic [11:0] a, output logic [11:0] o, o2);
  child #(.M(1)) c1 (.a(a), .o(o));
  child #(.M(3)) c2 (.a(a), .o(o2));
endmodule
