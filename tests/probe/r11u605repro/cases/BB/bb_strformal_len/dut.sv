package p;
  function void f(string q);
    int y;
    int x[$];
    y = q.len;
  endfunction
endpackage
package t;
  import p::*;
endpackage
module top;
  import t::*;
endmodule
