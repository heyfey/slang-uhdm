package p;
  typedef class c;
  class c;
    extern function void f();
  endclass
  function void c::f();
    bit a[c];
    a.delete();
  endfunction
endpackage
module top;
  import p::*;
endmodule
