module ch #(parameter type T = logic) (output logic [31:0] w);
  assign w = $bits(T);
endmodule
module top #(parameter int A = 13, parameter int B = 2) (output logic [31:0] w);
  typedef logic [$clog2(A)+B-1:0] c_t;
  ch #(.T(c_t)) c (.w(w));
endmodule
