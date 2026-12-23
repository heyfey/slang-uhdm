package p; localparam int N = 1024; localparam int W = N / 128 + 2; endpackage
package q; import p::*; typedef logic [W-1:0] t_t; endpackage
module dut import q::*; (input t_t a, output t_t o);
  assign o = a;
endmodule
