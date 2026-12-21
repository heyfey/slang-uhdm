package p;
  class base;
    typedef int unsigned size_t;
  endclass
  class leaf extends base;
  endclass
endpackage
module top;
  import p::*;
  function automatic int put(base::size_t n);
    return n;
  endfunction
  int r;
  initial r = put(3);
endmodule
