module leaf #(parameter type t = logic) (input t i, output logic [7:0] o);
  assign o = 8'(i);
endmodule
module dut #(parameter int N = 4) (output logic [7:0] o);
  leaf #(.t(int)) u (.i(int'(N)), .o(o));
endmodule
