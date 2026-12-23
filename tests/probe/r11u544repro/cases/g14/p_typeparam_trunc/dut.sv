module leaf #(parameter type t = logic) (input t i, output logic [7:0] o);
  assign o = 8'(i);
endmodule
module mid #(parameter int N = 4, parameter type t = logic) (output logic [7:0] o);
  leaf #(.t(t)) u (.i(t'(N + 7)), .o(o));
endmodule
module dut (output logic [7:0] o);
  mid #(.N(4), .t(logic [2:0])) m (.o(o));
endmodule
