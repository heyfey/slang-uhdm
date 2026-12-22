// v11u796 grid A: a module var, 2-D bit middle
package up;
  typedef bit [1:0][3:0] f0_t;
  typedef f0_t ff_t;
endpackage
module top;
  import up::*;
  ff_t x;
endmodule
