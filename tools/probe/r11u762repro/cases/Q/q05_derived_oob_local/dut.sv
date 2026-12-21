package p;
  class c;
    typedef int unsigned size_t;
    function size_t g(); return 1; endfunction
  endclass
  class d extends c;
    extern function void e();
  endclass
  function void d::e();
    size_t max_size = g();
  endfunction
endpackage
module top;
  p::d h; initial h = new;
endmodule
