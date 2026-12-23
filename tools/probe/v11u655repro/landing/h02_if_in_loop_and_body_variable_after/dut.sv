module top(output logic o);
  typedef struct packed { logic [8:0] lo; logic [8:0] hi; } cfg_t;
  localparam cfg_t pt = '{lo: 9'h004, hi: 9'h007};
  for (genvar i = 0; i < 3; i++) begin : g
    if (i != 1) begin : h
      logic [pt.hi:pt.lo] v;
    end
  end
  logic [pt.hi:pt.lo] w;
  assign o = g[0].h.v[4] ^ w[5];
endmodule
