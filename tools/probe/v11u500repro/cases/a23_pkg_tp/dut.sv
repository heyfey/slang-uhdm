// v11u500 attack: package with a type parameter and $bits in the package (no instance).
package pt;
  parameter type pt_t = logic [6:0];
  localparam int PW = $bits(pt_t);
endpackage
module dut(output int o);
  assign o = pt::PW;
endmodule
