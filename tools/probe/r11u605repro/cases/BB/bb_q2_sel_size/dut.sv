package p;
  function void f();
    int y;
    int x[$];
    int q[2][$];
    y = q[0].size;
  endfunction
endpackage
package t;
  import p::*;
endpackage
module top;
  import t::*;
endmodule
