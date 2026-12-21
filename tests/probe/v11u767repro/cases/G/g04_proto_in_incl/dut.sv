package p;
virtual class cache;
  typedef int unsigned size_t;
  pure virtual function size_t size();
endclass
`include "lru.svh"
  function lru::size_t lru::size();
    return 3;
  endfunction
endpackage
module top;
  p::lru l;
  initial l = new;
endmodule
