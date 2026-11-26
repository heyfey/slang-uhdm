module leaf #(parameter type t = logic [7:0]) (input t i, output logic [7:0] o);
  assign o = 8'(i);
endmodule
module dut #(parameter int P = 3, parameter type T = int) (output logic [7:0] o);
  leaf u (.i(T'(P + 1)), .o(o));
endmodule
