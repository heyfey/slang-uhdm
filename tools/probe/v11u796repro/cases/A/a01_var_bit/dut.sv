// v11u796 grid A: a module variable of the type, bit
package up;
  typedef bit [3:0] f0_t;
  typedef f0_t ff_t;
endpackage
module top;
  import up::*;
  ff_t x;
endmodule
