// § connCastTsNamed551: the type-parameter cast as an operand of the actual
module leaf (input logic [3:0] d, output logic [3:0] o);
  assign o = d;
endmodule
module mid #(parameter type t = logic) (input logic [3:0] i, output logic [3:0] o);
  leaf u (.d({1'b0, t'(i)}), .o(o));
endmodule
module dut (input logic [3:0] i, output logic [3:0] o);
  typedef logic [2:0] s_t;
  mid #(.t(s_t)) u (.i, .o);
endmodule
