package pk;
  typedef logic t_t;
endpackage
package px;
  import pk::*;
  export pk::t_t;
endpackage
module top;
  class C;
    px::t_t dv;
  endclass
endmodule
