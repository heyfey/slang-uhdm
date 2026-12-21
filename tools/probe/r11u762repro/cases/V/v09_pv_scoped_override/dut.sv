package p;
  virtual class c;
    typedef int unsigned size_t;
    pure virtual function size_t size();
  endclass
  class d extends c;
    virtual function c::size_t size(); return 0; endfunction
  endclass
endpackage
module top;
  p::d h; initial h = new;
endmodule
