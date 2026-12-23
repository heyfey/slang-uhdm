package p;
  typedef int unsigned size_t;
  virtual class cache;
    pure virtual function size_t size();
  endclass
endpackage
module top;
  p::cache l;
endmodule
