module ch #(parameter int M = 1, parameter type T = logic) (output logic [31:0] w);
  typedef logic [M:0] m_t;
  m_t loc;
  assign loc = '0;
  assign w = $bits(T) + $bits(loc);
endmodule
module top #(parameter int M = 9) (output logic [31:0] w);
  typedef logic [M-1:0] m_t;
  ch #(.T(m_t)) c (.w(w));
endmodule
