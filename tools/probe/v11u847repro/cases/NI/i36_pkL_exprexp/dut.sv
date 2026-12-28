package pk;
  typedef logic t_t;
endpackage
package px;
  import pk::*;
  export pk::t_t;
endpackage
module top;
  wire a, b;
  wire px::t_t dv = a & b;
endmodule
