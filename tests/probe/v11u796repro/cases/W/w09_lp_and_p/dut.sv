// v11u796 grid W: a parameter and a localparam
package up;
  typedef bit [3:0] f0_t;
  typedef f0_t ff_t;
  parameter ff_t PA = 1;
  localparam ff_t LB = 2;
endpackage
module top;
  import up::*;
endmodule
