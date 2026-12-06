package p;
  class c;
    int q[$];
    extern function void f();
  endclass
  function void c::f();
    int y;
    int x[$];
    y = q.size;
  endfunction
endpackage
package t;
  import p::*;
endpackage
module top;
  import t::*;
endmodule
