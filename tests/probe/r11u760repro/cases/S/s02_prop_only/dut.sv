package p;
  class cache #(type K=int);
    typedef int unsigned size_t;
    protected size_t m_max_size;
  endclass
endpackage
module top;
  p::cache#(int) l;
  initial l = new;
endmodule
