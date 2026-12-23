package p; localparam int unsigned N = 1024; localparam int unsigned W = $clog2(N); endpackage
package q; typedef logic [p::W-1:0] t_t; endpackage
module dut import q::*; (input t_t a, output t_t o);
  assign o = a;
endmodule
