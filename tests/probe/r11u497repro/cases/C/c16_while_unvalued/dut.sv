module dut(input int a, output int y);
  function automatic int f(int x);
    int t, u;
    t = 1;
    while (t < x) t = t + 1;
    u = 5;
    return t + u;
  endfunction
  assign y = f(a);
endmodule
