module dut(input int a, output int y);
  function automatic int g(int x);
    int t;
    t = 5;
    return t + x;
  endfunction
  function automatic int h(int z);
    int w;
    w = 3;
    return w + z;
  endfunction
  assign y = g(1) + h(a);
endmodule
