module ch #(parameter type T = logic) (output logic [31:0] w);
  assign w = $bits(T);
endmodule
module top #(parameter int A = 13) (output logic [31:0] w);
  typedef reg [A-1:0] r_t;
  ch #(.T(r_t)) c (.w(w));
endmodule
