package pk;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
  localparam cfg_t C = '{a: 1, b: 2};
endpackage
module top #(parameter pk::cfg_t K = pk::C) (output logic [31:0] o);
  typedef logic [K.b-1:0] t;
  typedef struct packed { t f; logic g; } s_t;
  localparam int unsigned N = $bits(s_t);
  assign o = N;
endmodule
