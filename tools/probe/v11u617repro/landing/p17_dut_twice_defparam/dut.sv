module child #(parameter type T = logic) (output logic [31:0] w);
  assign w = $bits(T);
endmodule
module mid #(parameter int TW = 44) (output logic [31:0] w);
  typedef logic [TW-1:0] tag_t;
  child #(.T(tag_t)) c (.w(w));
endmodule
module dut (output logic [31:0] w, v);
  mid a (.w(w));
  mid b (.w(v));
  defparam b.TW = 9;
endmodule
