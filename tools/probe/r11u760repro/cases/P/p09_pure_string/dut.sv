package p;
  virtual class cache;
    typedef string size_t;
    pure virtual function size_t size();
  endclass
endpackage
module top;
  p::cache l;
endmodule
