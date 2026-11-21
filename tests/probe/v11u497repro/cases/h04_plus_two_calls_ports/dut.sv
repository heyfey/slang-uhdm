module dut(input int a, input int b, output int y);
  function automatic int g(int x);
    int t;
    t = 5;
    return t + x;
  endfunction
  function automatic int h(int x);
    int w;
    w = 4;
    return w + x;
  endfunction
  assign y = g(a) + h(b);
endmodule
