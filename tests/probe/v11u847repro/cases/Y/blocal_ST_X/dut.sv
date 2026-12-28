package pk;
  typedef string t_t;
endpackage
package px;
  import pk::*;
  export pk::t_t;
endpackage
module top;
  initial begin : b
    px::t_t dv;
  end
endmodule
