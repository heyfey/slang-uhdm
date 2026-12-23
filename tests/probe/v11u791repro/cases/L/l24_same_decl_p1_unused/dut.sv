// v11u791 grid L: l24_same_decl_p1_unused
package p1;
  typedef bit [3:0] ff_t;
endpackage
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
endmodule
