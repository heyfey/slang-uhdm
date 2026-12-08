module ch #(parameter type T = logic) (output logic [31:0] w);
  typedef T u_t;
  u_t r;
  assign r = '0;
  assign w = $bits(u_t) + r[0];
endmodule
module top #(parameter int M = 9) (output logic [31:0] w);
  typedef logic [M-1:0] m_t;
  ch #(.T(m_t)) c (.w(w));
endmodule
