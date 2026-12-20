package p;
  virtual class cache;
    typedef logic [7:0] size_t;
    pure virtual function size_t size();
  endclass
endpackage
module top;
  p::cache l;
endmodule
