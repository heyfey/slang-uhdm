module ch #(parameter type T = logic) (output logic [31:0] w);
  assign w = $bits(T);
endmodule
module top #(parameter int M = 9) (output logic [31:0] w);
  typedef logic [(M > 4 ? M : 4)-1:0] m_t;
  ch #(.T(m_t)) c (.w(w));
endmodule
