package p;
  function void f();
    int y;
    int x[$];
    int aa[string];
    foreach (aa[k]) y = k.len;
  endfunction
endpackage
package t;
  import p::*;
endpackage
module top;
  import t::*;
endmodule
