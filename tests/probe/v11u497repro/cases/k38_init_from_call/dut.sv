module dut(input int a, output int y);
  function automatic int g(int x);
    int u;
    u = 2;
    return u * x;
  endfunction
  function automatic int f(int x);
    int t = g(x);
    int v;
    v = 1;
    return t + v;
  endfunction
  assign y = f(3);
endmodule
