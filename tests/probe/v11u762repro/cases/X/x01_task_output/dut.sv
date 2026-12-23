package p;
  class cache;
    typedef int unsigned size_t;
    extern task t(output size_t n);
  endclass
  task cache::t(output cache::size_t n);
    n = 0;
  endtask
endpackage
module top;
  p::cache c;
  initial c = new;
endmodule
