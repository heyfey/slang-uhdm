package ps;
  typedef struct packed { logic [7:0] a; } s_t;
endpackage
module m #(parameter type T = logic) (input T d, output logic [7:0] o);
  assign o = d;
endmodule
module dut (input logic [7:0] x, output logic [7:0] o, o2);
  typedef ps::s_t sa_t;
  m #(.T(ps::s_t)) u0 (.d(x), .o(o));
  m #(.T(logic [7:0])) u1 (.d(x), .o(o2));
endmodule
