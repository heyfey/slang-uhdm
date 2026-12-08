module child #(parameter type T = logic) (output logic [31:0] w);
  assign w = $bits(T);
endmodule
module dut (output logic [31:0] w);
  typedef logic [8-1:0] tag_t;
  child #(.T(tag_t)) c (.w(w));
endmodule
