package pk;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
  localparam cfg_t C = '{a: 1, b: 2};
endpackage
module top #(parameter pk::cfg_t K = pk::C) (output logic [31:0] o);
  typedef logic [K.b-1:0] t;
  logic [$bits(t)-1:0] w;
  assign w = '1;
  assign o = w;
endmodule
