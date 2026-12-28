package pk;
  typedef bit t_t;
endpackage
package px;
  import pk::*;
  export pk::t_t;
endpackage
module top;
  px::t_t dv;
endmodule
