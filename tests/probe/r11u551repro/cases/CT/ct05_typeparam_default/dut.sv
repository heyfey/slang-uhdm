// § connCastTsNamed551: a cast to a type parameter on its default
module leaf (input logic [3:0] d, output logic [3:0] o);
  assign o = d;
endmodule
module dut #(parameter type t = logic [3:0]) (input logic [3:0] i, output logic [3:0] o);
  leaf u (.d(t'(i)), .o(o));
endmodule
