package pk;
  typedef struct packed { int unsigned a; int unsigned b; int unsigned c; } cfg_t;
  localparam cfg_t C = '{a: 1, b: 2, c: 3};
endpackage
module top #(parameter pk::cfg_t K = pk::C) (output logic [31:0] o);
  logic [K.b-1:0] x;
  assign o = $bits(x);
endmodule
