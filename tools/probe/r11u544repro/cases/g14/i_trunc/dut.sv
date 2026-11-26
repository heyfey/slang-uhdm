module leaf #(parameter type t = logic) (input t i, output logic [7:0] o);
  assign o = 8'(i);
endmodule
module dut #(parameter int N = 12) (output logic [7:0] o);
  leaf #(.t(logic [2:0])) u (.i(3'(N)), .o(o));
endmodule
