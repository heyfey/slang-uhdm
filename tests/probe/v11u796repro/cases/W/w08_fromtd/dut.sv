// v11u796 grid W: set from another parameter of the type
package up;
  typedef bit [3:0] f0_t;
  typedef f0_t ff_t;
  parameter ff_t PA = 1;
  parameter ff_t PB = PA;
endpackage
module top;
  import up::*;
endmodule
