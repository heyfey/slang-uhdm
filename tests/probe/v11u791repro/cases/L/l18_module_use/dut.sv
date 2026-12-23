// v11u791 grid L: l18_module_use
package up;
  typedef bit [3:0] ff_t;
  parameter ff_t PA = 1;
endpackage
package t;
  import up::*;
endpackage
module top;
  import up::*;
  import t::*;
  ff_t v;
  initial v = PA;
endmodule
