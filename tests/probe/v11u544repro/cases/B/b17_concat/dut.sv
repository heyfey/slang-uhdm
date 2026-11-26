module leaf #(parameter type t = logic [7:0]) (input t i, output logic [7:0] o);
  assign o = 8'(i);
endmodule
module dut #(parameter int P = 4) (input logic [3:0] x, output logic [7:0] o);
  leaf u (.i({x, 4'(P + 1)}), .o(o));
endmodule
