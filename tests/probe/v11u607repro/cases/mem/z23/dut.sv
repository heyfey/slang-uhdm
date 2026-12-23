package pk;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
  localparam cfg_t C = '{a: 1, b: 2};
endpackage
module top #(parameter pk::cfg_t K = pk::C) (output logic [31:0] o);
  typedef struct packed { logic [K.b-1:0] x; logic [K.b-1:0] y; } s_t;
  localparam int N = $bits(s_t);
  assign o = N;
endmodule
