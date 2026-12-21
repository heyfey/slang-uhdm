package p;
  class base;
    typedef int unsigned size_t;
  endclass
  class leaf extends base;
    task run(input leaf::size_t n, output int r);
      r = n;
    endtask
  endclass
endpackage
module top;
  p::leaf l;
  initial l = new;
endmodule
