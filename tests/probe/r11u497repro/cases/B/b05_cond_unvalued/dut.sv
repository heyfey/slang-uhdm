module dut(input int a, output int y);
  function automatic int f(int x);
    int t, u;
    t = 1;
    if (x > 0) t = 2;
    u = 3;
    return t + u;
  endfunction
  assign y = f(a);
endmodule
