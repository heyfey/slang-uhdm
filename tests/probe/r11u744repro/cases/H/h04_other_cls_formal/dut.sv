package p;
  class d; endclass
  class c;
    extern function void f(output bit a[d]);
  endclass
  function void c::f(output bit a[d]);
    a.delete();
  endfunction
endpackage
module top;
  import p::*;
endmodule
