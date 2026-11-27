// § connCastTsTypeParamName551: a type parameter of the top module, not overridden
module leaf (input logic [3:0] d, output logic [3:0] o);
  assign o = d;
endmodule
module dut #(parameter type tt = logic [1:0]) (input logic [3:0] i, output logic [3:0] o);
  leaf uu (.d(tt'(i)), .o(o));
endmodule
