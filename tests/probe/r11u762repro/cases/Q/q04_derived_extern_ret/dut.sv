package p;
  class c;
    typedef int unsigned size_t;
  endclass
  class d extends c;
    extern function size_t size();
  endclass
  function d::size_t d::size();
    return 0;
  endfunction
endpackage
module top;
  p::d h; initial h = new;
endmodule
