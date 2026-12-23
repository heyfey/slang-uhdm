module child #(parameter type T = logic) (output logic [31:0] w);
  localparam type U = T;
  assign w = $bits(U);
endmodule
module dut #(parameter int TW = 44) (output logic [31:0] w);
  typedef logic [TW-1:0] tag_t;
  child #(.T(tag_t)) c (.w(w));
endmodule
