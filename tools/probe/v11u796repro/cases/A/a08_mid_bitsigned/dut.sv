// v11u796 grid A: a module var, bit signed middle
package up;
  typedef bit signed [3:0] f0_t;
  typedef f0_t ff_t;
endpackage
module top;
  import up::*;
  ff_t x;
endmodule
