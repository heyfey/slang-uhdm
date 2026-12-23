interface inner #(parameter type T = logic); T v; endinterface
interface outer #(parameter int TW = 6);
  typedef logic [TW-1:0] tag_t;
  inner #(.T(tag_t)) i ();
endinterface
module dut; outer o (); outer #(.TW(3)) p (); endmodule
