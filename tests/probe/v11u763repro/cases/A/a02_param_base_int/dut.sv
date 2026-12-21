package p;
  class base #(type T = int);
    typedef int unsigned size_t;
    T v;
  endclass
  class leaf extends base #(int);
    extern function new(leaf::size_t max_size = 256);
  endclass
  function leaf::new(leaf::size_t max_size = 256);
  endfunction
endpackage
module top;
  p::leaf l;
  initial l = new;
endmodule
