module ch #(parameter type T = logic) (output logic [31:0] w);
  assign w = $bits(T);
endmodule
module top (output logic [31:0] w);
  localparam int L = 6;
  typedef bit signed [L:1] s_t;
  ch #(.T(s_t)) c (.w(w));
endmodule
