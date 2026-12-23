package p; localparam int unsigned N = 1024; localparam int unsigned W = $clog2(N); endpackage
package q; import p::*; export p::*; localparam int unsigned Z = W; endpackage
module dut import q::*; (input logic [9:0] a, output logic [9:0] o);
  typedef logic [W-1:0] t_t;
  t_t x;
  assign x = a; assign o = x;
endmodule
