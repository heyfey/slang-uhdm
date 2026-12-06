package p;
  int q[$];
  function void f();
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
