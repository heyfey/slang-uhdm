package p;
  class node;
  endclass
  class base;
    typedef node nd_t;
  endclass
  class lru extends base;
    extern function void set(nd_t m);
  endclass
  function void lru::set(lru::nd_t m);
  endfunction
endpackage
module top;
  p::lru l;
  initial l = new;
endmodule
