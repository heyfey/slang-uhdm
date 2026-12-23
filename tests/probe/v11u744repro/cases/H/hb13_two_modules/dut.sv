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
package q;
  int z;
endpackage
import p::d;
module top;
  import p::*;
endmodule
module top2;
  import p::*;
endmodule
