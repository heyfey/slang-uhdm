module child #(parameter type T = logic) (output logic [31:0] w);
  assign w = $bits(T);
endmodule
module dut (output logic [31:0] w);
  localparam int TW = 44;
  typedef logic [TW-1:0] tag_t;
  typedef tag_t [1:0] pair_t;
  child #(.T(pair_t)) c (.w(w));
endmodule
