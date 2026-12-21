package p;
  class c;
    typedef int unsigned size_t;
  endclass
  class d extends c;
    function void f(); size_t n; n = 1; endfunction
  endclass
endpackage
module top;
  p::d h; initial h = new;
endmodule
