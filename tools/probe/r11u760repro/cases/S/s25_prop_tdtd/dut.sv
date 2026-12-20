package p;
  class cache;
    typedef int unsigned u_t;
    typedef u_t size_t;
    size_t m;
  endclass
endpackage
module top;
  p::cache l;
  initial l = new;
endmodule
