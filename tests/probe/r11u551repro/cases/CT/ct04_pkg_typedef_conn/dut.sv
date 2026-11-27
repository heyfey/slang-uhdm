// § connCastTsNamed551: a cast to a package typedef as a port actual
package p;
  typedef logic [2:0] s_t;
endpackage
module leaf (input logic [2:0] d, output logic [3:0] o);
  assign o = 4'(d);
endmodule
module dut (input logic [3:0] i, output logic [3:0] o);
  leaf u (.d(p::s_t'(i)), .o(o));
endmodule
