package p; localparam int unsigned N = 1024; localparam int unsigned W = $clog2(N); localparam int unsigned V = 4; endpackage
module dut import p::*; (input logic [31:0] a, output logic [31:0] o);
  typedef logic [W-1:0] t_t; t_t x [2]; assign x[0] = a[9:0]; assign x[1] = a[19:10];
  assign o = a;
endmodule
