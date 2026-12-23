module child #(parameter type T = logic) (input T d, output logic [31:0] w);
  localparam type U = T;
  U r;
  assign r = d;
  assign w = $bits(U) + r[0];
endmodule
module dut #(parameter int TW = 44) (input logic [TW-1:0] d, output logic [31:0] w, v);
  typedef logic [TW-1:0] tag_t;
  child #(.T(tag_t)) c (.d(d), .w(w));
  child #(.T(tag_t)) e (.d(d), .w(v));
endmodule
