package p;
  class base;
    typedef logic [15:0] word_t;
  endclass
  class leaf extends base;
    extern function void put(ref word_t w, input int k);
  endclass
  function void leaf::put(ref leaf::word_t w, input int k);
    w = k;
  endfunction
endpackage
module top;
  p::leaf l;
  initial l = new;
endmodule
