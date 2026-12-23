package p; localparam int unsigned N = 1024; localparam int unsigned W = $clog2(N); endpackage
module dut import p::*; (input logic [9:0] a, output logic o);
  always_comb case (a) W: o = 1; default: o = 0; endcase
endmodule
