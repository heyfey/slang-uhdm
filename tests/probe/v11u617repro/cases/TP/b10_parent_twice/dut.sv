module ch #(parameter type T = logic) (output logic [31:0] w);
  assign w = $bits(T);
endmodule
module md #(parameter int M = 2) (output logic [31:0] w);
  typedef logic [M-1:0] m_t;
  ch #(.T(m_t)) c (.w(w));
endmodule
module top (output logic [31:0] w1, w2, w3);
  md #(.M(5)) a (.w(w1));
  md #(.M(11)) b (.w(w2));
  md cc (.w(w3));
endmodule
