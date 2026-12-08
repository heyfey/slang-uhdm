module ch #(parameter type T = logic) (output logic [31:0] w);
  assign w = $bits(T);
endmodule
module top #(parameter int M = 3) (output logic [31:0] w);
  typedef logic [1:0][M:0][M-1:0] d3_t;
  ch #(.T(d3_t)) c (.w(w));
endmodule
