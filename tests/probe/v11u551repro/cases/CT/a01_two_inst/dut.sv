// § connCastTsTypeParamName551: two instances with different type parameters, named connection
module leaf (input logic [3:0] d, output logic [3:0] o);
  assign o = d;
endmodule
module mid #(parameter type tt = logic) (input logic [3:0] i, output logic [3:0] o);
  leaf uu (.d(tt'(i)), .o(o));
endmodule
module dut (input logic [3:0] i, output logic [3:0] o1, output logic [3:0] o2);
  typedef logic [2:0] s_t;
  typedef logic [1:0] r_t;
  mid #(.tt(s_t)) m1 (.i, .o(o1));
  mid #(.tt(r_t)) m2 (.i, .o(o2));
endmodule
