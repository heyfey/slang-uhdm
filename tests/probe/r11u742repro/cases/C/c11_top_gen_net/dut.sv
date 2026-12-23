package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
endpackage
module dut import p::*; (input logic [3:0] a, output logic [3:0] b);
  if (1) begin : g
    t_t x;
    assign x = a;
    assign b = x;
  end
endmodule
