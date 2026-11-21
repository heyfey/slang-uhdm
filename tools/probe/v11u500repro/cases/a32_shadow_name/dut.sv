// v11u500 attack: a default naming a package typedef that shares a type parameter's name in another module.
package pn;
  typedef logic [4:0] id_t;
endpackage
import pn::*;
module leaf #(parameter type rid_t = id_t) (output logic o);
  localparam int R = $bits(rid_t);
  assign o = '0;
endmodule
module other #(parameter type id_t = logic [9:0]) (output logic o);
  localparam int I = $bits(id_t);
  assign o = '0;
endmodule
module dut(output logic o1, o2);
  leaf u1 (.o(o1));
  other u2 (.o(o2));
endmodule
