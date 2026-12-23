typedef enum int { EA = 2, EB = 5 } e_t;
module child #(parameter type T = logic) (output logic [31:0] w);
  assign w = $bits(T);
endmodule
module dut #(parameter int TW = 44) (output logic [31:0] w);
  typedef logic [EB-1:0] tag_t;
  child #(.T(tag_t)) c (.w(w));
endmodule
