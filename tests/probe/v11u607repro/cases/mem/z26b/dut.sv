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
  localparam pk::cfg_t D1 = '{a: 3, b: 4};
  localparam pk::cfg_t D2 = '{a: 5, b: 6};
  child #(.K(D1)) u1 (.o(o1));
  child #(.K(D2)) u2 (.o(o2));
endmodule
