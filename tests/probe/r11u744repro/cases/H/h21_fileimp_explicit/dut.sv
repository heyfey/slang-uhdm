package p;
  class d; endclass
  typedef int td;
  class c;
    extern function void f();
  endclass
  function void c::f();
    bit a[d];
    bit t[td];
    a.delete();
    t.delete();
  endfunction
endpackage
package q;
  int z;
endpackage
import p::d;
module top;
  import p::*;
endmodule
