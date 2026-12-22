// v11u796 grid I: a class in a package reads PA
package up;
  typedef bit [3:0] f0_t;
  typedef f0_t ff_t;
  parameter ff_t PA = 1;
endpackage
package t;
  import up::*;
  class C;
    int x = PA;
  endclass
endpackage
module top;
  import t::*;
endmodule
