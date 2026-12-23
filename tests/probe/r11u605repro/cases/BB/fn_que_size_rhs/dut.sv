package p;
  function void f();
    int q[$];
    int x[$];
    int y;
    string z;
    q.push_back(1);
    y = q.size;
  endfunction
endpackage
package t;
  import p::*;
endpackage
module top;
  import t::*;
endmodule
