module lf #(parameter type T = logic) (input T d, output logic o);
  assign o = ^d;
endmodule
module rl #(parameter type T = logic) (input T d, output logic o);
  lf #(.T(T)) l (.d(d), .o(o));
endmodule
module top #(parameter int M = 9, parameter int K = 3) (input logic [8:0] d, input logic [2:0] e, output logic o1, o2);
  typedef logic [M-1:0] m_t;
  typedef logic [K-1:0] k_t;
  rl #(.T(m_t)) r1 (.d(d), .o(o1));
  rl #(.T(k_t)) r2 (.d(e), .o(o2));
endmodule
