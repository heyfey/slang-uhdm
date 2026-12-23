module child #(parameter type T = logic) (output logic [31:0] w);
  assign w = $bits(T);
endmodule
module dut #(parameter int TW = 44) (input logic [TW-1:0] d, output logic [31:0] w, output logic o);
  typedef logic [TW-1:0] tag_t;
  tag_t r;
  assign r = d;
  assign o = ^r;
  child #(.T(tag_t)) c (.w(w));
endmodule
