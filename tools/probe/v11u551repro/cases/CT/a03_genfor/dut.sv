// § connCastTsTypeParamName551: the cast actual inside a generate-for block
module leaf (input logic [3:0] d, output logic [3:0] o);
  assign o = d;
endmodule
module mid #(parameter type tt = logic) (input logic [7:0] i, output logic [7:0] o);
  for (genvar k = 0; k < 2; k++) begin : g
    leaf uu (.d(tt'(i[k*4+:4])), .o(o[k*4+:4]));
  end
endmodule
module dut (input logic [7:0] i, output logic [7:0] o);
  mid #(.tt(logic [1:0])) m (.i, .o);
endmodule
