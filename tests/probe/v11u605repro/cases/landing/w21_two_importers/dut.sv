package p;
  function int f();
    int y;
    int x[$];
    y = x.size;
    if (x.size > 1) y = 0;
    return y;
  endfunction
endpackage
package t;
  import p::*;
endpackage
package u;
  import p::*;
endpackage
module top;
  import t::*;
  import u::*;
endmodule
