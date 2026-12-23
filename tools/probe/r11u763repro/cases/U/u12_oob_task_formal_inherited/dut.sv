package p;
  class base;
    typedef int unsigned size_t;
  endclass
  class lru extends base;
    extern task t(size_t m);
  endclass
  task lru::t(lru::size_t m);
  endtask
endpackage
module top;
  p::lru l;
  initial l = new;
endmodule
