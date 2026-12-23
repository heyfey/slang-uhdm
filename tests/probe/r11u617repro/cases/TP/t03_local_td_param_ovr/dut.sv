module child #(parameter type T = logic) (output logic [31:0] w);
  assign w = $bits(T);
endmodule
module mid #(parameter int TW = 4) (output logic [31:0] w);
  typedef logic [TW-1:0] tag_t;
  child #(.T(tag_t)) c (.w(w));
endmodule
module dut (output logic [31:0] w, output logic [31:0] w2);
  mid #(.TW(44)) m (.w(w));
  mid m2 (.w(w2));
endmodule
