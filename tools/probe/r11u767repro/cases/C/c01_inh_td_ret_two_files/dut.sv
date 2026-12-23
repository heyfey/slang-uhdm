package p;
`include "c01_base.svh"
  class lru extends cache;
    extern virtual function size_t size();
  endclass
  function lru::size_t lru::size();
    return 3;
  endfunction
endpackage
module top;
  p::lru l;
  initial l = new;
endmodule
