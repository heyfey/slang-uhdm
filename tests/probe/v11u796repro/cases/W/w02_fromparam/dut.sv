// v11u796 grid W: set from another parameter
package up;
  typedef bit [3:0] f0_t;
  typedef f0_t ff_t;
  parameter int PB = 3;
  parameter ff_t PA = PB;
endpackage
module top;
  import up::*;
endmodule
