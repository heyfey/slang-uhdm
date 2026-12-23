module child #(parameter type T = logic) (output logic [31:0] w);
  assign w = $bits(T);
endmodule
package pk; localparam int W = 12; endpackage
module dut import pk::*; (output logic [31:0] w);
  typedef logic [W-1:0] tag_t;
  child #(.T(tag_t)) c (.w(w));
endmodule
