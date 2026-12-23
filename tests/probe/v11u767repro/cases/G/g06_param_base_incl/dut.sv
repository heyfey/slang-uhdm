package p;
`include "pbase.svh"
  class lru extends cache #(byte);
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
