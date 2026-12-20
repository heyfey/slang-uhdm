package pk;
  class c;
    typedef logic l_t;
    function int f(l_t a); return a; endfunction
  endclass
endpackage
module top;
  pk::c h; initial h = new;
endmodule
