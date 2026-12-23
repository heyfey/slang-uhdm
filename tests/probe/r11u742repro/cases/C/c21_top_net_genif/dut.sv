package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
endpackage
module leaf (input logic [3:0] a, output logic [3:0] b);
  assign b = a;
endmodule
module dut import p::*; #(parameter bit E = 1'b1) (input logic [3:0] a, output logic [3:0] b);
  t_t x;
  assign x = a;
  if (E) begin : g
    leaf u (.a(x), .b(b));
  end
endmodule
