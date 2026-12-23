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
    k l_plain;
  endfunction
endpackage
import p::*;
class s extends c;
endclass
module top;
  s h;
endmodule
