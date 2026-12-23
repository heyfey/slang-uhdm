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
package z2;
  import p::d;
endpackage
module top;
  import p::*;
endmodule

