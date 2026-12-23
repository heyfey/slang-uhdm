package p;
  function void f();
    int q[];
    int x[$];
    int y;
    string z;
    q = new[2];
    y = q.sum;
  endfunction
endpackage
package t;
  import p::*;
endpackage
module top;
  import t::*;
endmodule
