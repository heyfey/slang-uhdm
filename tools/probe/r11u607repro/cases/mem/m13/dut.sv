package pk;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
  localparam cfg_t C = '{a: 1, b: 2};
endpackage
module child #(parameter pk::cfg_t K = pk::C) (output logic [31:0] o);
  typedef logic [K.b-1:0] t;
  localparam int unsigned N = $bits(t);
  assign o = N;
endmodule
module top (output logic [31:0] o);
  child #(.K('{a: 3, b: 4})) u (.o);
endmodule
