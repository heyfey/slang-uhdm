// § connCastTsTypeParamName551: positional port connection
module leaf (input logic [3:0] d, output logic [3:0] o);
  assign o = d;
endmodule
module mid #(parameter type W_T = logic) (input logic [3:0] i, output logic [3:0] o);
  leaf uu (W_T'(i), o);
endmodule
module dut (input logic [3:0] i, output logic [3:0] o);
  mid #(logic [2:0]) m (i, o);
endmodule
