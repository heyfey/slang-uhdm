package pk;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
  localparam cfg_t C = '{a: 1, b: 2};
endpackage
module top #(parameter pk::cfg_t K = pk::C) (output logic [31:0] o);
  typedef logic [1:0][K.b-1:0] t2;
  localparam int N = $left(t2);
  assign o = N;
endmodule
