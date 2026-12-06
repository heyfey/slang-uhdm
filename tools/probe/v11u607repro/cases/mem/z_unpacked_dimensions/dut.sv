package pk;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
  localparam cfg_t C = '{a: 1, b: 2};
endpackage
module top #(parameter pk::cfg_t K = pk::C) (output logic [31:0] o);
  logic [K.b-1:0] x;
  localparam int N = $unpacked_dimensions(x);
  assign o = N + x;
endmodule
