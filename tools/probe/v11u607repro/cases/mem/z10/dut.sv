package pk;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
  localparam cfg_t C = '{a: 1, b: 2};
endpackage
module top #(parameter pk::cfg_t K = pk::C) (output logic [31:0] o);
  typedef struct packed { logic [K.b-1:0] f; logic g; } s_t;
  s_t v;
  localparam int N = $bits(v.f);
  assign o = N + v;
endmodule
