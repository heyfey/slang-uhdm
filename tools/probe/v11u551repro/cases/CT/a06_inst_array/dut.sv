// § connCastTsTypeParamName551: the cast actual on an instance array
module leaf (input logic [3:0] d, output logic [3:0] o);
  assign o = d;
endmodule
module mid #(parameter type tt = logic) (input logic [3:0] i, output logic [7:0] o);
  leaf uu [1:0] (.d(4'(tt'(i))), .o(o));
endmodule
module dut (input logic [3:0] i, output logic [7:0] o);
  mid #(.tt(logic [2:0])) m (.i, .o);
endmodule
