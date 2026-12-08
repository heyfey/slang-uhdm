module child #(parameter type T = logic) (input T d, output T q);
  assign q = d;
endmodule
module dut (input logic [43:0] d, output logic [43:0] q);
  localparam int TW = 44;
  typedef logic [TW-1:0] tag_t;
  child #(.T(tag_t)) c (.d(d), .q(q));
endmodule
