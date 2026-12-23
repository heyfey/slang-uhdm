module top(output logic o);
  typedef struct packed { logic [8:0] lo; logic [8:0] hi; } cfg_t;
  localparam cfg_t pt = '{lo: 2+2, hi: 3+4};
  logic [pt.hi:pt.lo] v;
  assign o = v[4];
endmodule
