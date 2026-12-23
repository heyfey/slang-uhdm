package p;
  function void f();
    int y;
    int x[$];
    int q[$];
    int size;
    y = q.size + size;
  endfunction
endpackage
package t;
  import p::*;
endpackage
module top;
  import t::*;
endmodule
