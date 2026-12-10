interface ifc;
  typedef struct packed { logic [8:0] lo; logic [8:0] hi; } cfg_t;
  localparam cfg_t pt = '{lo: 9'h004, hi: 9'h007};
  logic [pt.hi:pt.lo] d;
endinterface
module top(output logic o);
  for (genvar i = 0; i < 3; i++) begin : g
    ifc u ();
  end
  assign o = g[0].u.d[4];
endmodule
