package p;
  function automatic int f;
    input int a;
    int k = a + 1;
    static int s = 5;
    f = k + s;
  endfunction
endpackage
package p2;
  function automatic int g;
    input int b;
    int m = b;
    g = m;
  endfunction
endpackage
package q;
  import p::*;
  import p2::*;
endpackage
module top; endmodule
