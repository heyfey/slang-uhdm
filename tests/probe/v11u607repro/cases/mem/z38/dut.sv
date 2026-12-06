package pk;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
  localparam cfg_t C = '{a: 1, b: 2};
endpackage
module top (output logic [31:0] o);
  localparam pk::cfg_t K = pk::C;
  typedef logic [K.b-1:0] t;
  localparam int N = $bits(t);
  assign o = N;
endmodule
