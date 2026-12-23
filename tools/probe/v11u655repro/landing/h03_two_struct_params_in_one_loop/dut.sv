module top(output logic o);
  typedef struct packed { logic [8:0] lo; logic [8:0] hi; } cfg_t;
  localparam cfg_t pt = '{lo: 9'h004, hi: 9'h007};
  localparam cfg_t qt = '{lo: 9'h001, hi: 9'h002};
  for (genvar i = 0; i < 2; i++) begin : g
    logic [pt.hi:pt.lo] v;
    logic [qt.hi:qt.lo] u;
  end
  assign o = g[0].v[4] ^ g[1].u[1];
endmodule
