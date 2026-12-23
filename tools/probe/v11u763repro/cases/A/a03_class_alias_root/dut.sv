package p;
  class base;
    typedef int unsigned size_t;
  endclass
  class leaf extends base;
    extern function void put(size_t n);
  endclass
  typedef leaf leaf_t;
  function void leaf::put(leaf_t::size_t n);
  endfunction
endpackage
module top;
  p::leaf l;
  initial l = new;
endmodule
