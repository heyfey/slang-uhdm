module top(output logic o);
  typedef struct packed { logic [8:0] lo; logic [8:0] hi; } cfg_t;
  localparam cfg_t pt = '{lo: 9'h004, hi: 9'h007};
  for (genvar i = 0; i < 3; i++) begin : g
    logic [pt.hi:pt.lo] a, b;
  end
  assign o = g[0].a[4] ^ g[1].b[5];
endmodule
