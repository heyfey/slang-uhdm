package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
endpackage
interface leaf_if import p::*; ();
  logic [3:0] s;
  if ($bits(t_t) == 4) begin : g
    logic z;
  end
endinterface
module dut (input logic [3:0] a, output logic [3:0] b);
  leaf_if u ();
  assign u.s = a;
  assign b = u.s;
endmodule
