module child #(parameter type T = logic, parameter type U = logic) (output logic [31:0] w);
  assign w = $bits(T) + $bits(U);
endmodule
module dut #(parameter int TW = 44) (output logic [31:0] w);
  typedef logic [TW-1:0] tag_t;
  typedef logic [TW-1:0] tag2_t;
  child #(.T(tag_t), .U(tag2_t)) c (.w(w));
endmodule
