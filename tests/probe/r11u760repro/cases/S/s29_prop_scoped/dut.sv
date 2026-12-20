package p;
  class cache;
    typedef int unsigned size_t;
    cache::size_t m;
  endclass
endpackage
module top;
  p::cache l;
  initial l = new;
endmodule
