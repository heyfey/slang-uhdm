package pk;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
  localparam cfg_t C = '{a: 1, b: 2};
endpackage
module child #(parameter pk::cfg_t K = pk::C) (output logic [31:0] o);
  typedef logic [K.b-1:0] t;
  localparam int N = $bits(t);
  assign o = N;
endmodule
module top (output logic [31:0] o1, output logic [31:0] o2);
  child #(.K('{a: 3, b: 4})) u1 (.o(o1));
  child #(.K('{a: 5, b: 6})) u2 (.o(o2));
endmodule
