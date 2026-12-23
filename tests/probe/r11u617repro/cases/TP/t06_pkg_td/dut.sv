package pk;
  localparam int TW = 44;
  typedef logic [TW-1:0] tag_t;
endpackage
module child #(parameter type T = logic) (output logic [31:0] w);
  assign w = $bits(T);
endmodule
module dut (output logic [31:0] w);
  child #(.T(pk::tag_t)) c (.w(w));
endmodule
