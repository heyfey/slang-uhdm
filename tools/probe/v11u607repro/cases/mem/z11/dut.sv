package pk;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
  localparam cfg_t C = '{a: 1, b: 2};
endpackage
module top #(parameter pk::cfg_t K = pk::C) (output logic [31:0] o);
  typedef logic [K.b-1:0] t1;
  typedef t1 t2;
  typedef t2 t3;
  localparam int N = $bits(t3);
  assign o = N;
endmodule
