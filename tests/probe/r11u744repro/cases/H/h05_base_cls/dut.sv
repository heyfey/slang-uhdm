package p;
  class d; endclass
  class c extends d;
    extern function void f();
  endclass
  function void c::f();
    bit a[d];
    a.delete();
  endfunction
endpackage
module top;
  import p::*;
endmodule
