// § connCastTsTypeParamName551: a struct-typed type parameter
module leaf (input logic [3:0] d, output logic [3:0] o);
  assign o = d;
endmodule
module mid #(parameter type tt = logic) (input logic [3:0] i, output logic [3:0] o);
  leaf uu (.d(4'(tt'(i))), .o(o));
endmodule
module dut (input logic [3:0] i, output logic [3:0] o);
  typedef struct packed { logic [1:0] a; logic b; } st_t;
  mid #(.tt(st_t)) m (.i, .o);
endmodule
