package p;
  class c;
    extern function void f;
  endclass
  function void c::f;
    static bit first = 1;
    int k = 2, j = k;
    if (first) k = 3;
  endfunction
endpackage
package q;
  import p::*;
endpackage
module m;
  import p::*;
  initial begin c o = new; o.f(); end
endmodule
module top; m u(); endmodule
