package pk;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
  localparam cfg_t C = '{a: 1, b: 2};
endpackage
module top #(parameter pk::cfg_t K = pk::C, parameter type T = logic [K.b-1:0]) (output logic [31:0] o);
  localparam int N = $bits(T);
  assign o = N;
endmodule
