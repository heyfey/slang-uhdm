package ps;
  typedef struct packed { logic [7:0] a; } s_t;
endpackage
module m #(parameter int N = 2, parameter type T = logic) (input T [N-1:0] d, output logic [15:0] o);
  assign o = d;
endmodule
module dut (input logic [15:0] x, output logic [15:0] o);
  typedef ps::s_t sa_t;
  m #(.T(ps::s_t)) u0 (.d(x), .o(o));
endmodule
