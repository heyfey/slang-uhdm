// v11u796 grid I: PA read in an expression
package up;
  typedef bit [3:0] f0_t;
  typedef f0_t ff_t;
  parameter ff_t PA = 1;
endpackage
module top;
  import up::*;
  logic [3:0] x;
  assign x = PA + 1;
endmodule
