package p;
  function void f();
    string q;
    int x[$];
    int y;
    string z;
    q = "ab";
    $display(q.atoi);
  endfunction
endpackage
package t;
  import p::*;
endpackage
module top;
  import t::*;
endmodule
