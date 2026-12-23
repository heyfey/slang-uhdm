package p;
  class c;
    typedef int unsigned size_t;
  endclass
  class d extends c;
    typedef int unsigned size_t; function size_t size(); return 0; endfunction
  endclass
endpackage
module top;
  p::d h; initial h = new;
endmodule
