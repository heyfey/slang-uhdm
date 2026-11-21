// v11u502 VI: a class method with a `= new` local before a plain initialised one.
package p;
  class I; int v; endclass
  class C;
    int n;
    function void m;
      I it = new;
      int x = 5;
      it.v = x; n = it.v;
    endfunction
  endclass
endpackage
module top;
  import p::*;
  C c;
  initial begin c = new; c.m(); end
endmodule
