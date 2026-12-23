// r11u796 grid T: a package parameter typed by a typedef of a typedef, written qualified, one module importer
package up;
  typedef bit [3:0] f0_t;
  typedef up::f0_t ff_t;
  parameter ff_t PA = 1;
endpackage
module top;
  import up::*;
endmodule
