package p;
  class cache;
    typedef struct packed { logic a; } size_t;
    size_t m;
  endclass
endpackage
module top;
  p::cache l;
  initial l = new;
endmodule
