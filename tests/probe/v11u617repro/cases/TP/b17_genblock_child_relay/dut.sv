module lf #(parameter type T = logic) (input T d, output logic o);
  assign o = ^d;
endmodule
module rl #(parameter type T = logic) (input T d, output logic o);
  if (1) begin : gb
    lf #(.T(T)) l (.d(d), .o(o));
  end
endmodule
module top #(parameter int M = 9) (input logic [8:0] d, output logic o1);
  typedef logic [M-1:0] m_t;
  rl #(.T(m_t)) r1 (.d(d), .o(o1));
endmodule
