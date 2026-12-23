interface inner #(parameter type T = logic); T v; endinterface
module dut #(parameter int TW = 6) ();
  typedef logic [TW-1:0] tag_t;
  inner #(.T(tag_t)) i ();
  inner #(.T(tag_t)) j ();
endmodule
