module child #(parameter type T = logic) (input T d, output logic [31:0] w);
  typedef T u_t;
  u_t r;
  assign r = d;
  assign w = $bits(u_t) + r[0];
endmodule
module dut #(parameter int TW = 44) (input logic [TW-1:0] d, output logic [31:0] w);
  typedef logic [TW-1:0] tag_t;
  child #(.T(tag_t)) c (.d(d), .w(w));
endmodule
