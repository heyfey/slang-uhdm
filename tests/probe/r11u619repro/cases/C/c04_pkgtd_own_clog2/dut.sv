package q; localparam int unsigned N = 1024; localparam int unsigned W = $clog2(N); typedef logic [W-1:0] t_t; endpackage
module dut import q::*; (input t_t a, output t_t o);
  assign o = a;
endmodule
