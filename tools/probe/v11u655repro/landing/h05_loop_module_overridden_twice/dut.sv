package p;
  typedef struct packed { logic [8:0] lo; logic [8:0] hi; } cfg_t;
endpackage
module m import p::*; #(parameter cfg_t pt = '{lo: 9'h004, hi: 9'h007}) (output logic o);
  for (genvar i = 0; i < 2; i++) begin : g
    logic [pt.hi:pt.lo] v;
  end
  assign o = g[0].v[pt.lo];
endmodule
module top(output logic a, output logic b);
  import p::*;
  m #(.pt('{lo: 9'h001, hi: 9'h003})) u1 (.o(a));
  m u2 (.o(b));
endmodule
