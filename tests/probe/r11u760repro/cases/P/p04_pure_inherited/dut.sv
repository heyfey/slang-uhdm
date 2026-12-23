package p;
  virtual class base;
    typedef int unsigned size_t;
  endclass
  virtual class cache extends base;
    pure virtual function size_t size();
  endclass
endpackage
module top;
  p::cache l;
endmodule
