module leaf #(parameter type T = logic) (input T d, output logic o);
  assign o = ^d;
endmodule
module child #(parameter type T = logic) (input T d, output logic o);
  localparam type U = T;
  U r;
  assign r = d;
  leaf #(.T(U)) l (.d(r), .o(o));
endmodule
module dut #(parameter int TW = 6) (input logic [TW-1:0] d, output logic o);
  typedef logic [TW-1:0] tag_t;
  child #(.T(tag_t)) c (.d(d), .o(o));
endmodule
