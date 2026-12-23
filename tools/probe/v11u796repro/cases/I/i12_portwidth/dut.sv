// v11u796 grid I: PA as a port width
package up;
  typedef bit [3:0] f0_t;
  typedef f0_t ff_t;
  parameter ff_t PA = 1;
endpackage
module top
  import up::*;
  (input logic [PA-1:0] d);
endmodule
