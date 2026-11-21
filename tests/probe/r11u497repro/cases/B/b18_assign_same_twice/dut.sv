module dut(input int a, output int y);
  function automatic int f(int x);
    int t, u;
    t = 5;
    u = t;
    t = 6;
    return t + u + x;
  endfunction
  assign y = f(a);
endmodule
