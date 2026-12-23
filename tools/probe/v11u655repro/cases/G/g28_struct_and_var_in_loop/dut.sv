module top(output logic o);
  typedef struct packed { logic [8:0] lo; logic [8:0] hi; } cfg_t;
  localparam cfg_t pt = '{lo: 9'h004, hi: 9'h007};
  for (genvar i = 0; i < 3; i++) begin : g
    logic [pt.hi:pt.lo] w;
    struct packed { logic [pt.hi:pt.lo] f; logic e; } s;
  end
  assign o = g[0].s.e;
endmodule
