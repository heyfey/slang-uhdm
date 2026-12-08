module ch #(parameter type T = logic) (output logic [31:0] w);
  assign w = $bits(T);
endmodule
module top #(parameter int A = 3, parameter int B = 4) (output logic [31:0] w);
  typedef logic [A*B-1:0] wide_t;
  ch #(.T(wide_t)) c (.w(w));
endmodule
