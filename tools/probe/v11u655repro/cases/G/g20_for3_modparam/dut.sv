package pk;
  typedef struct packed { logic [8:0] lo; logic [8:0] hi; } cfg_t;
  localparam cfg_t DEF = '{lo: 9'h004, hi: 9'h007};
endpackage
module top import pk::*; #(parameter cfg_t C = DEF) (output logic o);
  for (genvar i = 0; i < 3; i++) begin : g
    logic [C.hi:C.lo] v;
  end
  assign o = g[0].v[4];
endmodule
