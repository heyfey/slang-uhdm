package p;
  class base;
    typedef int unsigned size_t;
  endclass
  class cache extends base;
    size_t m;
  endclass
endpackage
module top;
  p::cache l;
  initial l = new;
endmodule
