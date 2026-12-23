package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
endpackage
interface ifc import p::*; ();
  logic [3:0] v;
  for (genvar i = 0; i < $bits(t_t); i++) begin : g
    logic q;
  end
endinterface
module dut (input logic [3:0] a, output logic [3:0] b);
  ifc i0 ();
  assign i0.v = a;
  assign b = i0.v;
endmodule
