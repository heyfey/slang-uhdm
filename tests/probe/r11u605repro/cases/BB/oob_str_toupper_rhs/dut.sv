package p;
  class c;
    extern function void f();
  endclass
  function void c::f();
    string q;
    int x[$];
    int y;
    string z;
    q = "ab";
    z = q.toupper;
  endfunction
endpackage
package t;
  import p::*;
endpackage
module top;
  import t::*;
endmodule
