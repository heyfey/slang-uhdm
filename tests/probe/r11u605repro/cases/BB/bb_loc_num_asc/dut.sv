package p;
  function void f();
    int y;
    int x[$];
    int q[string];
    y = q.num;
  endfunction
endpackage
package t;
  import p::*;
endpackage
module top;
  import t::*;
endmodule
