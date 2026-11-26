module leaf #(parameter type t = logic [7:0]) (input t i, output logic [7:0] o);
  assign o = 8'(i);
endmodule
module dut #(parameter int P = 4) (output logic [7:0] o);
  leaf u (.i(8'(P * 2 - 1)), .o(o));
endmodule
