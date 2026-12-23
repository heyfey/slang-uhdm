module dut(input int a, output int y);
  function automatic int g(int x);
    int t;
    t = 5;
    return t + x;
  endfunction
  function automatic int f(int x);
    return g(x);
  endfunction
  always_comb y = f(a);
endmodule
