package pk;
  class b;
    typedef int t_t;
  endclass
  class c extends b;
    function t_t f();
      return 1;
    endfunction
  endclass
endpackage
module top;
  import pk::*;
  c h;
endmodule
