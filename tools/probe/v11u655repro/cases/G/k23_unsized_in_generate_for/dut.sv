module top(output logic o);
  typedef struct packed { logic [8:0] lo; logic [8:0] hi; } cfg_t;
  localparam cfg_t pt = '{lo: 'h4, hi: 'h7};
  for (genvar i = 0; i < 3; i++) begin : g
    logic [pt.hi:pt.lo] v;
  end
  assign o = g[0].v[4];
endmodule
