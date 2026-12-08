module ch #(parameter type T = logic) (input T d, output logic [31:0] w, output T q);
  localparam int B = $bits(T);
  localparam T Z = '0;
  T v;
  assign v = T'(d + 1);
  assign q = v ^ Z;
  assign w = B;
endmodule
module top #(parameter int M = 9) (input logic [8:0] d, output logic [31:0] w, output logic [8:0] q);
  typedef logic [M-1:0] m_t;
  ch #(.T(m_t)) c (.d(d), .w(w), .q(q));
endmodule
