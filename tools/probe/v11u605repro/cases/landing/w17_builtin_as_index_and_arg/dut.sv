package p;
  function int f();
    int y;
    int x[$];
    int z[4];
    y = z[x.size];
    y = y + $clog2(x.size + 1);
    return y;
  endfunction
endpackage
package t;
  import p::*;
endpackage
module top;
  import t::*;
endmodule
