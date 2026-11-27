// § connCastTsTypeParamName551: a type-parameter cast and a typedef cast in one actual
module leaf (input logic [5:0] d, output logic [5:0] o);
  assign o = d;
endmodule
module mid #(parameter type tt = logic) (input logic [3:0] i, output logic [5:0] o);
  typedef logic [2:0] lt3;
  leaf uu (.d({tt'(i), lt3'(i)}), .o(o));
endmodule
module dut (input logic [3:0] i, output logic [5:0] o);
  mid #(.tt(logic [2:0])) m (.i, .o);
endmodule
