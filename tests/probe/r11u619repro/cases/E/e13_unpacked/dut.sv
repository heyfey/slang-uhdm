package p; localparam int unsigned N = 1024; localparam int unsigned W = $clog2(N); endpackage
module dut import p::*; (input logic [9:0] a, output logic [9:0] o);
  logic [9:0] m [W-1:0];
  assign m[0] = a;
  assign o = m[0];
endmodule
