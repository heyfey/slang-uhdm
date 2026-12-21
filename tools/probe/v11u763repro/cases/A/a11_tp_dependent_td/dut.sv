package p;
  class base #(type T = int);
    typedef T elem_t;
  endclass
  class leaf extends base #(byte);
    extern function void put(elem_t e);
  endclass
  function void leaf::put(leaf::elem_t e);
  endfunction
endpackage
module top;
  p::leaf l;
  initial l = new;
endmodule
