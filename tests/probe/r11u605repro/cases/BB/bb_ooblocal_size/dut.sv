package p;
  class c;
    extern function void f();
  endclass
  function void c::f();
    int y;
    int x[$];
    int q[$];
    y = q.size;
  endfunction
endpackage
package t;
  import p::*;
endpackage
module top;
  import t::*;
endmodule
