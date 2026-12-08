module ch #(parameter type T = logic) (input T d, output logic [31:0] w);
  localparam type U = T;
  U r;
  assign r = d;
  assign w = $bits(U) + r[0];
endmodule
module top #(parameter int M = 9) (input logic [8:0] d, output logic [31:0] w1, w2);
  typedef logic [M-1:0] m_t;
  ch #(.T(m_t)) c1 (.d(d), .w(w1));
  ch #(.T(m_t)) c2 (.d(d), .w(w2));
endmodule
