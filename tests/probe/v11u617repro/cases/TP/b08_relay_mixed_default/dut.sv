module lf #(parameter type T = logic [1:0]) (input T d, output logic o);
  assign o = ^d;
endmodule
module rl #(parameter type T = logic, parameter type U = logic [2:0]) (input T d, input U e, output logic o, o2);
  lf #(.T(T)) l (.d(d), .o(o));
  lf #(.T(U)) l2 (.d(e), .o(o2));
endmodule
module top #(parameter int M = 9) (input logic [8:0] d, input logic [2:0] e, output logic o1, o2);
  typedef logic [M-1:0] m_t;
  rl #(.T(m_t)) r1 (.d(d), .e(e), .o(o1), .o2(o2));
endmodule
