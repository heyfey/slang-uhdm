// § connCastTsTypeParamName551: the type parameter cast passed to a type-parameterized port
module leaf #(parameter type t = logic) (input t d, output t o);
  assign o = d;
endmodule
module dut #(parameter type tt = logic [2:0]) (input logic [3:0] i, output tt o);
  leaf #(.t(tt)) uu (.d(tt'(i)), .o(o));
endmodule
