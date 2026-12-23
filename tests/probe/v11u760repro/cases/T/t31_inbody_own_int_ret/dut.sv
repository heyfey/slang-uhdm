package pk;
  class b;
    int x;
  endclass
  class c extends b;
    typedef int t_t;
    function t_t f();
      return 1;
    endfunction
  endclass
endpackage
module top;
  import pk::*;
  c h;
endmodule
