module leaf #(parameter int TW = 1, parameter type T = logic) (input T d, output logic o);
  assign o = ^d;
endmodule
module relay #(parameter int TW = 2, parameter type T = logic) (input T d, output logic o);
  leaf #(.T(T)) l (.d(d), .o(o));
endmodule
module dut #(parameter int TW = 6) (input logic [TW-1:0] d, output logic o, o2);
  typedef logic [TW-1:0] tag_t;
  leaf #(.T(tag_t)) a (.d(d), .o(o));
  relay #(.T(tag_t)) r (.d(d), .o(o2));
endmodule
