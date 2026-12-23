package p;
  class d; endclass
  class c;
    extern function void f();
  endclass
  function void c::f();
    bit a[d];
    a.delete();
  endfunction
endpackage
module top;
  import p::*;
  d mx;
endmodule
