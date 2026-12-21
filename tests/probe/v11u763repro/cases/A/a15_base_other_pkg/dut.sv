package q;
  class base;
    typedef int unsigned size_t;
  endclass
endpackage
package p;
  class leaf extends q::base;
    extern function void put(size_t n);
  endclass
  function void leaf::put(leaf::size_t n);
  endfunction
endpackage
module top;
  p::leaf l;
  initial l = new;
endmodule
