// § connCastTsTypeParamName551: a type parameter overridden with a package typedef
package pp;
  typedef logic [2:0] p_t;
endpackage
module leaf (input logic [3:0] d, output logic [3:0] o);
  assign o = d;
endmodule
module mid #(parameter type tt = logic) (input logic [3:0] i, output logic [3:0] o);
  leaf uu (.d(tt'(i)), .o(o));
endmodule
module dut (input logic [3:0] i, output logic [3:0] o);
  mid #(.tt(pp::p_t)) m (.i, .o);
endmodule
