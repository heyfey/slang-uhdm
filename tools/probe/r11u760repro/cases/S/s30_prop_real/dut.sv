package p;
  class cache;
    typedef real size_t;
    size_t m;
  endclass
endpackage
module top;
  p::cache l;
  initial l = new;
endmodule
