package p;
  virtual class cache;
    typedef int unsigned size_t;
    pure virtual function size_t size();
  endclass
  class lru extends cache;
    virtual function int unsigned size();
      return 0;
    endfunction
  endclass
endpackage
module top;
  p::lru l;
  initial l = new;
endmodule
