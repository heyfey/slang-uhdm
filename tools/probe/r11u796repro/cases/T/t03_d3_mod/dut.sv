// r11u796 grid T: a package parameter typed by a typedef of a typedef, one module importer
package up;
  typedef bit [3:0] f1_t;
  typedef f1_t f0_t;
  typedef f0_t ff_t;
  parameter ff_t PA = 1;
endpackage
module top;
  import up::*;
endmodule
