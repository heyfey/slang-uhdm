module dut(input int a, output int y);
  function automatic int h(int x);
    int w;
    w = 4;
    return w + x;
  endfunction
  function automatic int g(int x);
    int t;
    t = 5;
    return h(x) + t;
  endfunction
  function automatic int f(int x);
    int u;
    u = 6;
    return g(x) + u;
  endfunction
  assign y = f(a);
endmodule
