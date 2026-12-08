module child #(parameter type T = logic) (output logic [31:0] w);
  assign w = $bits(T);
endmodule
module dut (output logic [31:0] w);
  localparam int TW = 44;
  typedef logic [TW-1:0] tag_t;
  child #(.T(tag_t)) c (.w(w));
endmodule
module child2 #(parameter type T = logic) (input logic [43:0] d, output logic [43:0] q);
  T r;
  always_comb r = d;
  assign q = r;
endmodule
module top2 (input logic [43:0] d, output logic [43:0] q);
  localparam int TW = 44;
  typedef logic [TW-1:0] tag_t;
  child2 #(.T(tag_t)) c (.d(d), .q(q));
endmodule
