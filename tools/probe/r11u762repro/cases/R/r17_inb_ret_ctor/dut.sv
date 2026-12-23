package p;
  class c; typedef int unsigned size_t; endclass
  class d extends c;
    size_t m;
    function new(); m = size(); endfunction
    function size_t size(); size_t size_t_l; return 0; endfunction
  endclass
endpackage
module top;
  p::d h; initial h = new;
endmodule
