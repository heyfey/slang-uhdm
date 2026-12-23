module child #(parameter type T = logic) (output logic [31:0] w);
  assign w = $bits(T);
endmodule
module dut (output logic [31:0] w, output logic [31:0] w2);
  localparam int TW = 44;
  typedef logic [TW-1:0] tag_t;
  child #(.T(tag_t)) c (.w(w));
  child #(.T(tag_t)) c2 (.w(w2));
endmodule
