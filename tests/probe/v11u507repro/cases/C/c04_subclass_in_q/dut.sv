package p;
  class c;
    extern virtual function void f;
  endclass
  function void c::f;
    static bit first = 1;
    if (first) first = 0;
  endfunction
endpackage
package q;
  import p::*;
  class d extends c;
    extern virtual function void f;
  endclass
  function void d::f;
    int k = 5;
    if (k) k = 1;
  endfunction
endpackage
package r;
  import q::*;
endpackage
module top; endmodule
