package pk;
  typedef logic t_t;
endpackage
package px;
  import pk::*;
  export pk::t_t;
endpackage
module top;
  for (genvar i = 0; i < 2; i++) begin : g
    px::t_t dv;
  end
endmodule
