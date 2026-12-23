package p;
  class cache;
    typedef int unsigned size_t;
    protected size_t m_max_size;
  endclass
endpackage
module top;
  import p::*;
  cache l;
  initial l = new;
endmodule
