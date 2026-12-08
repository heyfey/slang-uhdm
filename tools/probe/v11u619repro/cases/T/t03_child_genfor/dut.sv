package p; localparam int unsigned N = 1024; localparam int unsigned W = $clog2(N); endpackage
module child import p::*; (input logic [9:0] a, output logic [9:0] o);
  typedef logic [W-1:0] t_t;
  t_t x;
  assign x = a; assign o = x;
endmodule
module top(input logic [9:0] a, output logic [9:0] o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    child u(.a(a), .o(o[i]));
  end
endmodule
