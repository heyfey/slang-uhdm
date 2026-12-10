module top(output logic o);
  typedef struct packed { logic [8:0] lo; logic [8:0] hi; } cfg_t;
  localparam cfg_t pt = '{lo: 9'h004, hi: 9'h007};
  for (genvar i = 0; i < 3; i++) begin : g
    logic [pt.hi:pt.lo] v;
  end
  logic [pt.hi:pt.lo] w;
  assign w = 0;
  assign o = g[0].v[4] ^ w[4];
endmodule
