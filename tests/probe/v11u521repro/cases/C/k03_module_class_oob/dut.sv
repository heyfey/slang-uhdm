module dut(output int y);
  function int f(int a);
    int t;
    t = 0;
    if (a > 1) t = 3;
    return t;
  endfunction
  class c;
    extern function int m(int x);
  endclass
  function int c::m(int x);
    return f(x);
  endfunction
  assign y = 1;
endmodule
