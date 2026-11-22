package p;
  class c;
    extern function void f(int a);
  endclass
  function void c::f(int a);
    int k = a;
    if (k) k = 2;
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top; endmodule
