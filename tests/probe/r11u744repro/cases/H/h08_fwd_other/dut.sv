package p;
  typedef class d;
  class c;
    extern function void f();
  endclass
  function void c::f();
    bit a[d];
    a.delete();
  endfunction
  class d; endclass
endpackage
module top;
  import p::*;
endmodule
