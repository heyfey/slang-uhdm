package p;
  class cache;
    typedef int unsigned size_t;
    function void f();
      size_t m;
    endfunction
  endclass
endpackage
module top;
  p::cache l;
  initial l = new;
endmodule
