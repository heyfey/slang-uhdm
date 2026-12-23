package p;
  typedef struct packed { logic [8:0] lo; logic [8:0] hi; } cfg_t;
  localparam cfg_t pt = '{lo: 9'h004, hi: 9'h007};
endpackage
module top import p::*; (output logic o);
  logic [pt.hi:pt.lo] v;
  assign o = v[4];
endmodule
