package pk;
  typedef logic [3:0] t_t;
endpackage
package px;
  import pk::*;
  export pk::t_t;
endpackage
module top;
  function automatic void f();
    px::t_t dv;
  endfunction
endmodule
