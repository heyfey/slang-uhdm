
module child #(parameter type T = logic [3:0]) (output logic [31:0] w);
  assign w = $bits(T);
endmodule
module dut #(parameter int TW = 44) (output logic [31:0] w);
  typedef logic [TW-1:0] tag_t;
  child #(.T(tag_t)) c (.w(w));
endmodule
