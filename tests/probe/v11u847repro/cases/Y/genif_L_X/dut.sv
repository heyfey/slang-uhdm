package pk;
  typedef logic t_t;
endpackage
package px;
  import pk::*;
  export pk::t_t;
endpackage
module top;
  if (1) begin : g
    px::t_t dv;
  end
endmodule
