package ps;
  typedef struct packed { logic [7:0] a; } s_t;
endpackage
module m #(parameter type T = logic)
  (input T [3:0] a_i, output logic [63:0] o);
  T [1:0] tv;
  assign tv = a_i[1:0];
  assign o = 64'(a_i) ^ 64'(tv);
endmodule
module dut (input logic [63:0] x, output logic [63:0] o);
  typedef ps::s_t sa_tttt;
  m #(.T(ps::s_t)) u0 (.a_i(x[31:0]), .o(o));
endmodule
