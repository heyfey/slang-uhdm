package pk;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
  localparam cfg_t C = '{a: 1, b: 2};
  typedef logic [C.b-1:0] t;
endpackage
module top #(parameter pk::cfg_t K = pk::C) (output logic [31:0] o);
  localparam int N = $bits(pk::t);
  assign o = N;
endmodule
