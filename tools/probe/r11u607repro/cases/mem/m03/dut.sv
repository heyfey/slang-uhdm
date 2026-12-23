package pk;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
endpackage
module top #(parameter pk::cfg_t K = '{a: 1, b: 2}) (output logic [31:0] o);
  logic [K.b-1:0] x;
  assign o = $bits(x);
endmodule
