package p;
  class q #(type T=int); endclass
  typedef q#(int) qt;
  class c;
    extern function new();
  endclass
  function c::new();
    qt r;
  endfunction
endpackage
module top;
  import p::*;
  class s extends c;
  endclass
  s h;
endmodule
