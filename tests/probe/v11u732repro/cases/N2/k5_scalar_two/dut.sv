package ps;
  typedef struct packed { int unsigned N; int unsigned M; } cfg_t;
  typedef struct packed { logic [7:0] a; } s_t;
endpackage
module m #(parameter type T = logic)
  (input T a_i, input T b_i, output logic [63:0] o);
  assign o = 64'(a_i) ^ 64'(b_i);
endmodule
module dut (input logic [63:0] x, output logic [63:0] o);
  typedef ps::s_t sa_t;
  m #(.T(sa_t)) u0 (.a_i(x[7:0]), .b_i(x[7:0]), .o(o));
endmodule
