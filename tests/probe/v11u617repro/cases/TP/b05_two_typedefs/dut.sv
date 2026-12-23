module ch #(parameter type T = logic) (output logic [31:0] w);
  assign w = $bits(T);
endmodule
module top #(parameter int M = 9, parameter int K = 3) (output logic [31:0] w1, w2);
  typedef logic [M-1:0] m_t;
  typedef bit [K:0] k_t;
  ch #(.T(m_t)) c1 (.w(w1));
  ch #(.T(k_t)) c2 (.w(w2));
endmodule
