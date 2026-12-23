module leaf #(parameter type t = logic [7:0]) (input t i, output logic [7:0] o);
  assign o = 8'(i);
endmodule
module dut #(parameter int P = 3, parameter int W = 6) (output logic [7:0] o);
  leaf u (.i(W'(P + 1)), .o(o));
endmodule
