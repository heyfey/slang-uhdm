package p;
  virtual class cache_base;
    typedef int idx_t;
    pure virtual function idx_t count();
  endclass
  class lru extends cache_base;
    virtual function idx_t count();
      return 0;
    endfunction
  endclass
endpackage
module top;
  p::lru l;
  initial l = new;
endmodule
