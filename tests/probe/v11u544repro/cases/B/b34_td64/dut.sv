module leaf #(parameter type t = logic [7:0]) (input t i, output logic [7:0] o);
  assign o = 8'(i);
endmodule
module dut #(parameter int P = 7) (output logic [7:0] o);
  typedef logic [63:0] t64;
  leaf u (.i(t64'(P + 1)), .o(o));
endmodule
