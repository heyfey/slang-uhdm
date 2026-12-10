module top(output logic o);
  typedef struct packed { logic [8:0] lo; logic [8:0] hi; } cfg_t;
  localparam cfg_t pt = '{lo: 9'sd4, hi: 9'sd7};
  logic [pt.hi:pt.lo] v;
  assign o = v[4];
endmodule
