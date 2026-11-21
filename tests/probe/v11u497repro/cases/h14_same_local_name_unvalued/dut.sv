module dut(input int a, output int y);
  function automatic int g(int x);
    int t;
    t = 5;
    return t + x;
  endfunction
  function automatic int f(int x);
    int t;
    t = 6;
    return t + g(x);
  endfunction
  assign y = f(a);
endmodule
