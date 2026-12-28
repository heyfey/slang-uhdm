package pk;
  typedef logic t_t;
endpackage
package px;
  import pk::*;
  export pk::t_t;
endpackage
module top;
  function automatic void f(input px::t_t dv);
  endfunction
endmodule
