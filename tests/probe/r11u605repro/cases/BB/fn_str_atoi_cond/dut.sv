package p;
  function void f();
    string q;
    int x[$];
    int y;
    string z;
    q = "ab";
    if (q.atoi == 0) y = 1;
  endfunction
endpackage
package t;
  import p::*;
endpackage
module top;
  import t::*;
endmodule
