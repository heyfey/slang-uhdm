package p;
  class base;
    typedef enum int {A, B} kind_t;
  endclass
  class leaf extends base;
    extern function void put(kind_t k);
  endclass
  function void leaf::put(leaf::kind_t k);
  endfunction
endpackage
module top;
  p::leaf l;
  initial l = new;
endmodule
