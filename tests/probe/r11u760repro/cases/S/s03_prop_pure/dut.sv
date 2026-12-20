package p;
  virtual class cache #(type K=int);
    typedef int unsigned size_t;
    pure virtual function size_t size();
    protected size_t m_max_size;
  endclass
endpackage
module top;
  p::cache#(int) l;
endmodule
