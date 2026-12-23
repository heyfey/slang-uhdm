module top(output logic o);
  typedef struct packed { logic [8:0] lo; logic [8:0] hi; } cfg_t;
  localparam cfg_t pt = '{lo: 'h4, hi: 'h7};
  for (genvar i = 0; i < 3; i++) begin : g
    wire  [pt.hi:pt.lo] n;
    logic [pt.hi:pt.lo] v;
    assign n = v;
  end
  assign o = g[2].n[4];
endmodule
