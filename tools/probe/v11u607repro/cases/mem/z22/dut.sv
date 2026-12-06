package pk;
  typedef struct packed { int unsigned b; } in_t;
  typedef struct packed { in_t a; int unsigned c; } cfg_t;
  localparam cfg_t C = '{a: '{b: 2}, c: 1};
endpackage
module top #(parameter pk::cfg_t K = pk::C) (output logic [31:0] o);
  typedef logic [K.a.b-1:0] t;
  localparam int N = $bits(t);
  assign o = N;
endmodule
