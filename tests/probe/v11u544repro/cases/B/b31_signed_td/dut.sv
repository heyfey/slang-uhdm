module leaf #(parameter type t = logic [7:0]) (input t i, output logic [7:0] o);
  assign o = 8'(i);
endmodule
module dut #(parameter int P = 3) (output logic [7:0] o);
  typedef logic signed [7:0] st;
  leaf u (.i(st'(P + 1)), .o(o));
endmodule
