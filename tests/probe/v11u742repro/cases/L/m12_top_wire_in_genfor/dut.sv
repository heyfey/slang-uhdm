package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
endpackage
module dut import p::*; (input logic [3:0] a, output logic [3:0] b);
  for (genvar i = 0; i < 2; i++) begin : g
    wire t_t x;
    assign x = a;
  end
  assign b = g[0].x;
endmodule
