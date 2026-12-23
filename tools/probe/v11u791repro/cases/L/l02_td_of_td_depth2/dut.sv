// v11u791 grid L: l02_td_of_td_depth2
package up;
  typedef bit [3:0] f0_t;
  typedef f0_t ff_t;
  parameter ff_t PA = 1;
endpackage
package t;
  import up::*;
endpackage
module top;
  import up::*;
  import t::*;
endmodule
