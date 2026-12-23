package p;
  function int f(int a);
    int t;
    t = 0;
    if (a > 1) t = 3;
    return t;
  endfunction
endpackage
package q;
  import p::*;
  function int g(int x);
    int u;
    u = 4;
    return u + x;
  endfunction
  function int k(int x);
    return g(x);
  endfunction
endpackage
module dut(output int y);
  assign y = 1;
endmodule
