package p;
  typedef int unsigned u_t;
  class cache;
    typedef u_t size_t;
    size_t m;
  endclass
endpackage
module top;
  p::cache l;
  initial l = new;
endmodule
