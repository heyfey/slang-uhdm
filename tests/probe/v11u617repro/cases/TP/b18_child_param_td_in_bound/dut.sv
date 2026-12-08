module ch #(parameter type T = logic) (output logic [31:0] w);
  assign w = $bits(T);
endmodule
module top #(parameter int M = 9) (output logic [31:0] w);
  localparam int N = M + 1;
  typedef logic [N:M] m_t;
  ch #(.T(m_t)) c (.w(w));
endmodule
