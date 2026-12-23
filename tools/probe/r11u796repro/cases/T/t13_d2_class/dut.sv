// r11u796 grid T: a package parameter typed by a typedef of a typedef, a class of another package imports it
package up;
  typedef bit [3:0] f0_t;
  typedef f0_t ff_t;
  parameter ff_t PA = 1;
endpackage
package t;
  import up::*;
  class C;
    int x;
  endclass
endpackage
module top;
  import t::*;
endmodule
