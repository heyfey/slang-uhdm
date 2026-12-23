package p;
  virtual class cache_base;
    typedef int idx_t;
    pure virtual function idx_t count();
  endclass
  class lru extends cache_base;
    extern virtual function idx_t count();
  endclass
  function lru::idx_t lru::count();
    return 0;
  endfunction
endpackage
module top;
  p::lru l;
  initial l = new;
endmodule
