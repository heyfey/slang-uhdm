package p;
  class c;
    typedef int unsigned size_t;
  endclass
  class d extends c;
    extern function new(size_t max_size = 256);
  endclass
  function d::new(d::size_t max_size = 256);
  endfunction
endpackage
module top;
  p::d h; initial h = new;
endmodule
