module leaf #(parameter type t = logic) (input t i, output logic [7:0] o);
  assign o = 8'(i);
endmodule
module dut #(parameter int N = 4) (input logic [7:0] x, output logic [7:0] o);
  leaf #(.t(logic [7:0])) u (.i(x ^ 8'(N)), .o(o));
endmodule
