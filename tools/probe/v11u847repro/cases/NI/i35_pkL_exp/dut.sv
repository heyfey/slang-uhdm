package pk;
  typedef logic t_t;
endpackage
package px;
  import pk::*;
  export pk::t_t;
endpackage
module top;
  wire px::t_t dv = 1'b1;
endmodule
