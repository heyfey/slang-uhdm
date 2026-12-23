module top(output logic o);
  typedef struct packed { logic [8:0] lo; logic [8:0] hi; } cfg_t;
  localparam cfg_t pt = '{lo: 9'h004, hi: 9'h007};
  logic [pt.hi:pt.lo] w;
  struct packed { logic [pt.hi:pt.lo] f; logic e; } s;
  assign w = 0;
  assign o = s.e ^ w[4];
endmodule
