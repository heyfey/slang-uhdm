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
import p::*;
class e;
  function void g(int x); endfunction
endclass
module top;
endmodule
