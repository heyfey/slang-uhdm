module top(output logic o);
  typedef struct packed { logic [8:0] lo; logic [8:0] hi; } cfg_t;
  localparam cfg_t pt = '{lo: 9'h004, hi: 9'h007};
  for (genvar i = 0; i < 2; i++) begin : g
    logic [pt.hi:pt.lo] v;
  end
  if (1) begin : h
    logic [pt.hi:pt.lo] x;
  end
  assign o = g[0].v[4] ^ h.x[4];
endmodule
