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
  export p::f;
endpackage
module m;
  import q::*;
  int x;
  initial x = f(2);
endmodule
module top; m u(); endmodule
