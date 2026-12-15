package p;
  class q #(type T=int); endclass
  class k; endclass
  class rt;
    typedef k qt;
  endclass
  class c;
    extern function new();
  endclass
  function c::new();
    rt::qt r;
  endfunction
endpackage
module top;
  import p::*;
  class s extends c;
  endclass
  s h;
endmodule
