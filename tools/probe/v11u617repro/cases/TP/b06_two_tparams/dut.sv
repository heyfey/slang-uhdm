module ch #(parameter type T = logic, parameter type U = logic) (output logic [31:0] w);
  assign w = $bits(T) + $bits(U);
endmodule
module top #(parameter int M = 9, parameter int K = 3) (output logic [31:0] w);
  typedef logic [M-1:0] m_t;
  typedef logic [K-1:0] k_t;
  ch #(.T(m_t), .U(k_t)) c (.w(w));
endmodule
