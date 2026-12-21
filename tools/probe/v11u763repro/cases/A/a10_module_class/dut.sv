module top;
  class base;
    typedef int unsigned size_t;
  endclass
  class leaf extends base;
    extern function void put(size_t n);
  endclass
  function void leaf::put(leaf::size_t n);
  endfunction
  leaf l;
  initial l = new;
endmodule
