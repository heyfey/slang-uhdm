package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
endpackage
interface leaf_if import p::*; (input t_t a);
  t_t s;
  assign s = a;
endinterface
module dut (input logic [3:0] a, output logic [3:0] b);
  leaf_if u (.a(a));
  assign b = u.s;
endmodule
