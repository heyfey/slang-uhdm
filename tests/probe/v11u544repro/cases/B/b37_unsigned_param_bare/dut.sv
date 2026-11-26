module leaf #(parameter type t = logic [7:0]) (input t i, output logic [7:0] o);
  assign o = 8'(i);
endmodule
module dut #(parameter int unsigned P = 7) (output logic [7:0] o);
  leaf u (.i(8'(P)), .o(o));
endmodule
