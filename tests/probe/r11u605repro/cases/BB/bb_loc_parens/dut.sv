package p;
  function void f();
    int y;
    int x[$];
    int q[$];
    y = q.size();
  endfunction
endpackage
package t;
  import p::*;
endpackage
module top;
  import t::*;
endmodule
