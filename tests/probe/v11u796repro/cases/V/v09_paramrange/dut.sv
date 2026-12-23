// v11u796 grid V: depth 2 over bit [W-1:0]
package up;
  localparam int W = 4;
  typedef bit [W-1:0] f0_t;
  typedef f0_t ff_t;
  parameter ff_t PA = 1;
endpackage
module top;
  import up::*;
endmodule
