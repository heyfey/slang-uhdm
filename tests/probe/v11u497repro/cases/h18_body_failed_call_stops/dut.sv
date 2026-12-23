module dut(input int a, output int y);
  function automatic int g(int x);
    int t;
    t = 5;
    return t + x;
  endfunction
  function automatic int f(int x);
    int u, v, w;
    v = 2;
    u = g(x);
    w = 7;
    return u + v + w;
  endfunction
  assign y = f(a);
endmodule
