localparam int UW = 6;
module child #(parameter type T = logic) (output logic [31:0] w);
  assign w = $bits(T);
endmodule
module dut #(parameter int TW = 44) (output logic [31:0] w);
  typedef logic [UW-1:0] tag_t;
  child #(.T(tag_t)) c (.w(w));
endmodule
