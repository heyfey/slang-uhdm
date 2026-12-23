module sub(output logic o);
  typedef struct packed { logic [8:0] lo; logic [8:0] hi; } cfg_t;
  localparam cfg_t pt = '{lo: 'h4, hi: 'h7};
  logic [pt.hi:pt.lo] v;
  assign o = v[4];
endmodule
module top(output logic o, p);
  sub u1(.o(o));
  sub u2(.o(p));
endmodule
