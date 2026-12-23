module leaf #(parameter type t = logic) (input t i, output logic [7:0] o);
  assign o = 8'(i);
endmodule
module dut (input logic [7:0] x, output logic [7:0] o);
  leaf #(.t(logic [2:0])) u (.i(3'(x)), .o(o));
endmodule
