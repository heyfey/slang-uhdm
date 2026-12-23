package p;
  function int f(int a);
    int t;
    t = 0;
    if (a > 1) t = 3;
    return t;
  endfunction
  function int h(int x);
    return f(x);
  endfunction
endpackage
package q;
  import p::*;
  function int g();
    return 1;
  endfunction
endpackage
module dut(output int y);
  import q::*;
  assign y = 1;
endmodule
