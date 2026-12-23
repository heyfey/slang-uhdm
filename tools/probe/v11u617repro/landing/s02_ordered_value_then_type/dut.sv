module child #(parameter int K = 1, parameter type T = logic) (output logic [31:0] w);
  assign w = $bits(T);
endmodule
module dut #(parameter int TW = 44) (output logic [31:0] w);
  typedef logic [TW-1:0] tag_t;
  typedef logic [TW:0] tag2_t;
  child #(3, tag_t) c (.w(w));
endmodule
