// v11u796 grid A: a class property, bit
package up;
  typedef bit [3:0] f0_t;
  typedef f0_t ff_t;
  class C;
    ff_t m;
  endclass
endpackage
module top;
  import up::*;
endmodule
