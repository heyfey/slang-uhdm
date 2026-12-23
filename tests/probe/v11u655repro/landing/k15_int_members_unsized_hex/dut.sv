module top(output logic o);
  typedef struct packed { int lo; int hi; } cfg_t;
  localparam cfg_t pt = '{lo: 'h4, hi: 'h7};
  logic [pt.hi:pt.lo] v;
  assign o = v[4];
endmodule
