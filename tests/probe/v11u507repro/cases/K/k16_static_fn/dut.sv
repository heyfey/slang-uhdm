package p;
  function int f;
    input int a;
    static int x = 1;
    f = a + x;
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top; endmodule
