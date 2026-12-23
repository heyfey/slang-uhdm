module leaf #(parameter type T = logic) (input T d, output logic o);
  assign o = ^d;
endmodule
module r1 #(parameter type T = logic) (input T d, output logic o);
  leaf #(.T(T)) l (.d(d), .o(o));
endmodule
module r2 #(parameter type T = logic) (input T d, output logic o);
  r1 #(.T(T)) l (.d(d), .o(o));
endmodule
module mid #(parameter int TW = 6) (input logic [TW-1:0] d, output logic o);
  typedef logic [TW-1:0] tag_t;
  r2 #(.T(tag_t)) r (.d(d), .o(o));
endmodule
module dut (input logic [5:0] d, input logic [2:0] e, output logic o, p);
  mid a (.d(d), .o(o));
  mid #(.TW(3)) b (.d(e), .o(p));
endmodule
