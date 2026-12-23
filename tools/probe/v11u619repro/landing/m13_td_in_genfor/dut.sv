package p; localparam int unsigned N = 1024; localparam int unsigned W = $clog2(N); localparam int unsigned V = 4; endpackage
module dut import p::*; (input logic [31:0] a, output logic [31:0] o);
  for (genvar i = 0; i < 2; i++) begin : g typedef logic [W-1:0] t_t; t_t x; assign x = a[9:0]; end
  assign o = a;
endmodule
