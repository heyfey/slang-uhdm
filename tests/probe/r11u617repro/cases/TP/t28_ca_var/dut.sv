module dut (input logic [43:0] d, output logic [43:0] q);
  localparam int TW = 44;
  typedef logic [TW-1:0] tag_t;
  child4 #(.T(tag_t)) c (.d(d), .q(q));
endmodule
module child4 #(parameter type T = logic) (input logic [43:0] d, output logic [43:0] q);
  T r;
  assign r = d;
  assign q = r;
endmodule
