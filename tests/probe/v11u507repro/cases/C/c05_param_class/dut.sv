package p;
  class c #(int W = 2);
    extern function void f;
  endclass
  function void c::f;
    int k = W;
    if (k) k = 1;
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top; endmodule
