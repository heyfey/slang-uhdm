package p; localparam int unsigned N = 1024; localparam int unsigned W = $clog2(N); endpackage
module dut import p::*; (input logic [W-1:0] a, output logic [9:0] o);
  assign o = a;
endmodule
