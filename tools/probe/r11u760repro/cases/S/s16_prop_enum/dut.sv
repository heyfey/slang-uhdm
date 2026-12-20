package p;
  class cache;
    typedef enum { A, B } size_t;
    size_t m;
  endclass
endpackage
module top;
  p::cache l;
  initial l = new;
endmodule
