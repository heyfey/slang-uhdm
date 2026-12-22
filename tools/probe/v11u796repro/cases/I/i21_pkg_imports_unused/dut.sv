// v11u796 grid I: a package importing home, the module importing both
package up;
  typedef bit [3:0] f0_t;
  typedef f0_t ff_t;
  parameter ff_t PA = 1;
endpackage
package t;
  import up::*;
  parameter int Q = PA;
endpackage
module top;
  import up::*;
  import t::*;
endmodule
