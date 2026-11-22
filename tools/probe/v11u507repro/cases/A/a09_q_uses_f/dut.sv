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
  localparam int L = 3;
  function automatic int h(int z);
    return f(z) + L;
  endfunction
endpackage
module top; endmodule
