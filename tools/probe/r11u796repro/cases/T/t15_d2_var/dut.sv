// r11u796 grid T: a package parameter typed by a typedef of a typedef, read into a variable of the type
package up;
  typedef bit [3:0] f0_t;
  typedef f0_t ff_t;
  parameter ff_t PA = 1;
endpackage
module top (output logic [3:0] o);
  import up::*;
  ff_t v;
  assign v = PA;
  assign o = v;
endmodule
