module top(output logic o);
  typedef struct packed { logic [8:0] lo; logic [8:0] hi; } cfg_t;
  localparam cfg_t pt = '{lo: 9'h004, hi: 9'h007};
  typedef struct packed { logic [pt.hi:pt.lo] f; logic g; } s_t;
  s_t body;
  for (genvar i = 0; i < 3; i++) begin : g
    s_t v;
    logic [pt.hi:pt.lo] w;
  end
  assign o = body.g ^ g[0].v.g ^ g[1].w[4];
endmodule
