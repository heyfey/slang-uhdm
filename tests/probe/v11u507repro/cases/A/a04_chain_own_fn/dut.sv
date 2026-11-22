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
  function automatic int g;
    input int b;
    int m = b * 2;
    g = m;
  endfunction
endpackage
package r;
  import q::*;
endpackage
module top; endmodule
