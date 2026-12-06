package p;
  class c;
    int x[$];
    function int f();
      int z[$];
      int y;
      y = z.size;
      if (z.size > 1) y = x.size;
      return y;
    endfunction
  endclass
endpackage
package t;
  import p::*;
endpackage
module top;
  import t::*;
endmodule
