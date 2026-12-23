// v11u791 grid L: l16_class_param_default
package up;
  typedef bit [3:0] ff_t;
  parameter ff_t PA = 1;
endpackage
package t;
  import up::*;
  class C #(ff_t W = PA);
    int x;
  endclass
  typedef C #(2) c2_t;
endpackage
module top;
  import up::*;
  import t::*;
  c2_t h;
endmodule
