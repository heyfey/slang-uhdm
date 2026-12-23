// § connCastTsTypeParamName551: a cast to a LOCALPARAM type
module leaf (input logic [3:0] d, output logic [3:0] o);
  assign o = d;
endmodule
module dut (input logic [3:0] i, output logic [3:0] o);
  localparam type lt = logic [2:0];
  leaf uu (.d(lt'(i)), .o(o));
endmodule
