// a package parameter typed by a package scalar typedef; two importing packages read it
package up;
  typedef bit [3:0] ff_t;
  parameter ff_t PA = 1;
endpackage
package t;
  import up::*;
  int v = PA;
endpackage
package u;
  import up::*;
  int w = PA;
endpackage
module top;
  import up::*;
  import t::*;
  import u::*;
endmodule
