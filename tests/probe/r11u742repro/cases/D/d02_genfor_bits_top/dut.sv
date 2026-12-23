package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
endpackage
module dut import p::*; (input logic [3:0] a, output logic [3:0] b);
  for (genvar i = 0; i < $bits(t_t); i++) begin : g
    assign b[i] = a[i];
  end
endmodule
