// r11u796 grid T: a package parameter typed by a typedef of a typedef, one module importer
package up;
  typedef enum bit [3:0] {A0, A1} f0_t;
  typedef f0_t ff_t;
  parameter ff_t PA = A1;
endpackage
module top;
  import up::*;
endmodule
