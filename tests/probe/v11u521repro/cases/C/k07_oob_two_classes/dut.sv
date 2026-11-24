package p;
  function int f(int a);
    int t;
    t = 0;
    if (a > 1) t = 3;
    return t;
  endfunction
  class c;
    extern function int m(int x);
  endclass
  class d;
    extern function int m(int x);
  endclass
  function int c::m(int x);
    return f(x);
  endfunction
  function int d::m(int x);
    return f(2);
  endfunction
endpackage
module dut(output int y);
  assign y = 1;
endmodule
