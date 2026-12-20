package p;
  typedef int unsigned size_t;
  class cache;
    size_t m;
  endclass
endpackage
module top;
  p::cache l;
  initial l = new;
endmodule
