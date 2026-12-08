module leaf #(parameter int TW = 1, parameter type T = logic) (input T d, output logic o);
  assign o = ^d;
endmodule
module mid #(parameter int TW = 3, parameter type T = logic) (input T d, output logic o);
  leaf #(.T(T)) l (.d(d), .o(o));
endmodule
module relay #(parameter int TW = 2, parameter type T = logic) (input T d, output logic o);
  mid #(.T(T)) m (.d(d), .o(o));
endmodule
module dut (input logic [7:0] d, output logic o);
  localparam int TW = 8;
  typedef bit [TW-1:0] tag_t;
  relay #(.T(tag_t)) r (.d(d), .o(o));
endmodule
