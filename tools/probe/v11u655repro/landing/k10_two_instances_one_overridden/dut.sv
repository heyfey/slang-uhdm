package p;
  typedef struct packed { logic [8:0] lo; logic [8:0] hi; } cfg_t;
endpackage
module sub import p::*; #(parameter cfg_t pt = '{lo: 9'h004, hi: 9'h007}) (output logic o);
  logic [pt.hi:pt.lo] v;
  assign o = v[4];
endmodule
module top(output logic o, p);
  sub u1(.o(o));
  sub #(.pt('{lo: 9'h002, hi: 9'h005})) u2(.o(p));
endmodule
