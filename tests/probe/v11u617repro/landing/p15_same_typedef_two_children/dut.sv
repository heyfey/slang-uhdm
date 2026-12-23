module child #(parameter type T = logic) (output logic [31:0] w);
  assign w = $bits(T);
endmodule
module other #(parameter type T = logic) (input T d, output logic o);
  assign o = ^d;
endmodule
module dut #(parameter int TW = 44) (input logic [TW-1:0] d, output logic [31:0] w, output logic o);
  typedef logic [TW-1:0] tag_t;
  child #(.T(tag_t)) c (.w(w));
  other #(.T(tag_t)) x (.d(d), .o(o));
endmodule
