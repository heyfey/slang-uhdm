module dut(input int a, output int y);
  function automatic int f(int x, int z);
    int t, u;
    t = 1;
    if (z > 0) t = 2;
    u = 3;
    return t + u + x;
  endfunction
  assign y = f(1, a);
endmodule
