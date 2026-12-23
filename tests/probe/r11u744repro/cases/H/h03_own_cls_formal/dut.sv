package p;
  class d; endclass
  class c;
    extern function void f(output bit a[c]);
  endclass
  function void c::f(output bit a[c]);
    a.delete();
  endfunction
endpackage
module top;
  import p::*;
endmodule
