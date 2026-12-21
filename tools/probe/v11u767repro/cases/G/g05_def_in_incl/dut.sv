package p;
virtual class cache;
  typedef int unsigned size_t;
  pure virtual function size_t size();
endclass
  class lru extends cache;
    extern virtual function size_t size();
  endclass
`include "lrudef.svh"
endpackage
module top;
  p::lru l;
  initial l = new;
endmodule
