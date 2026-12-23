// v11u791 grid L: l23_other_td_same_pkg
package up;
  typedef bit [3:0] ff_t;
  typedef bit [3:0] gg_t;
  parameter gg_t PA = 1;
endpackage
package t;
  import up::*;
endpackage
module top;
  import up::*;
  import t::*;
endmodule
