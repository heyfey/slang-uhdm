package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
endpackage
module leaf (input logic [3:0] a, output logic [3:0] b);
  assign b = a;
endmodule
module dut import p::*; (input logic [3:0] a, output logic [3:0] b [3]);
  t_t x;
  assign x = a;
  for (genvar i = 0; i < 3; i++) begin : g
    leaf u (.a(x), .b(b[i]));
  end
endmodule
