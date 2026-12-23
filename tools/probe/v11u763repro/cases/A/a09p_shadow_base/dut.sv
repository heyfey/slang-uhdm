package p;
  class base;
    typedef int unsigned size_t;
  endclass
  class leaf extends base;
    typedef shortint unsigned size_t;
    extern function void put(base::size_t n);
  endclass
  function void leaf::put(base::size_t n);
  endfunction
endpackage
module top;
  p::leaf l;
  initial l = new;
endmodule
