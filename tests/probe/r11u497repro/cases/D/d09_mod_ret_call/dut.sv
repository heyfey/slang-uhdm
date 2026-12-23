module dut(input int a, output int y);
  function automatic int g(int x);
    int t;
    t = 5;
    return t + x;
  endfunction
  function automatic int h(int x);
    return g(x) + 1;
  endfunction
  always_comb y = h(a);
endmodule
