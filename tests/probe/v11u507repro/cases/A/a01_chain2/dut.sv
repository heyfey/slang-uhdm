package p;
  function automatic int f;
    input int a;
    int k = a + 1;
    static int s = 5;
    f = k + s;
  endfunction
endpackage
package q;
  import p::*;
endpackage
package r;
  import q::*;
endpackage
module top; endmodule
