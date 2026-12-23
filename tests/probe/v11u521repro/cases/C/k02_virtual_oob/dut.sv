package p;
  function int f(int a);
    int t;
    t = 0;
    if (a > 1) t = 3;
    return t;
  endfunction
  class c;
    extern virtual function int m(int x);
  endclass
  function int c::m(int x);
    return f(x);
  endfunction
endpackage
module dut(output int y);
  assign y = 1;
endmodule
