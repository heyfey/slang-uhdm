package p;
  class c;
    extern function void f;
  endclass
  function void c::f;
    int a[2] = '{1, 2};
    int k = 2;
    if (k) k = 3;
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top; endmodule
