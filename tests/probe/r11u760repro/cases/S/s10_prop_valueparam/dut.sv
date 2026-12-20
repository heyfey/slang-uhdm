package p;
  class cache #(int K=1);
    typedef int unsigned size_t;
    protected size_t m_max_size;
  endclass
endpackage
module top;
  p::cache#(2) l;
  initial l = new;
endmodule
