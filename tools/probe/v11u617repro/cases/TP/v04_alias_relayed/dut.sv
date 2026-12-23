module gc #(parameter type T = logic) (output logic [31:0] w);
  assign w = $bits(T);
endmodule
module ch #(parameter type T = logic) (output logic [31:0] w);
  localparam type U = T;
  gc #(.T(U)) g (.w(w));
endmodule
module top #(parameter int M = 9) (output logic [31:0] w);
  typedef logic [M-1:0] m_t;
  ch #(.T(m_t)) c (.w(w));
endmodule
