module leaf #(parameter type t = logic) (input t i, output logic [7:0] o);
  assign o = 8'(i);
endmodule
module dut #(parameter int N = 4, parameter int W = 3) (output logic [7:0] o);
  leaf #(.t(logic [2:0])) u (.i(W'(N - 1)), .o(o));
endmodule
