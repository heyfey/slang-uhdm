// v11u791 grid L: l09_two_params
package up;
  typedef bit [3:0] ff_t;
  parameter ff_t PA = 1;
  parameter ff_t PB = 2;
endpackage
package t;
  import up::*;
endpackage
module top;
  import up::*;
  import t::*;
endmodule
