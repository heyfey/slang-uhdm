package p;
  class c;
    typedef int unsigned size_t;
    extern function size_t size();
  endclass
  function c::size_t c::size();
    return 0;
  endfunction
endpackage
module top;
  p::c h; initial h = new;
endmodule
