// § connCastTsNamed551: a cast to a module typedef as a port actual
module leaf (input logic [2:0] d, output logic [3:0] o);
  assign o = 4'(d);
endmodule
module dut (input logic [3:0] i, output logic [3:0] o);
  typedef logic [2:0] s_t;
  leaf u (.d(s_t'(i)), .o(o));
endmodule
