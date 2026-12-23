package p;
  virtual class cache #(type K=int);
    typedef integer size_t;
    pure virtual function size_t size();
    pure virtual function size_t count();
  endclass
endpackage
module top;
  p::cache#(int) l;
endmodule
