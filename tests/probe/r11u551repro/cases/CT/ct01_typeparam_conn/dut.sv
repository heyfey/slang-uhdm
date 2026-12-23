// § connCastTsNamed551: a cast to an overridden TYPE PARAMETER as a port actual
module leaf #(parameter type t = logic) (input t d, output logic [3:0] o);
  assign o = 4'(d);
endmodule
module mid #(parameter type t = logic) (input logic [3:0] i, output logic [3:0] o);
  leaf #(.t(t)) u (.d(t'(i + 4'd1)), .o(o));
endmodule
module dut (input logic [3:0] i, output logic [3:0] o);
  typedef logic [2:0] s_t;
  mid #(.t(s_t)) u (.i, .o);
endmodule
