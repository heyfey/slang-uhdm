module ch #(parameter type T = logic) (output logic [31:0] w);
  assign w = $bits(T);
endmodule
module top #(parameter int M = 9) (output logic [31:0] w);
  function automatic int f(int x); return x + 1; endfunction
  typedef logic [f(M)-1:0] m_t;
  ch #(.T(m_t)) c (.w(w));
endmodule
