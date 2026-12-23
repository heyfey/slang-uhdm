package p;
  class k; endclass
  class rt;
    typedef k qt;
  endclass
  class c;
    extern function new();
  endclass
  function c::new();
    rt::qt l_scoped;
  endfunction
endpackage
module top;
  import p::*;
  class s;
  endclass
  s h;
endmodule
