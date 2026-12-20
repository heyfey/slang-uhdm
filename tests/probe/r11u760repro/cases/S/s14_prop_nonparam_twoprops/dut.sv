package p;
  class cache;
    typedef int unsigned size_t;
    size_t a;
    size_t b;
  endclass
endpackage
module top;
  p::cache l;
  initial l = new;
endmodule
