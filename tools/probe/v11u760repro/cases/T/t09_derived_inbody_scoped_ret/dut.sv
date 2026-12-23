package pk;
  class b;
    typedef logic [7:0] t_t;
  endclass
  class c extends b;
    function b::t_t f();
      return 1;
    endfunction
  endclass
endpackage
module top;
  import pk::*;
  c h;
endmodule
