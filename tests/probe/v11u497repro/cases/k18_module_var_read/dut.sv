module dut(input int a, output int y);
  int m;
  assign m = a;
  function automatic int f(int x);
    int t, u;
    t = m;
    u = 5;
    return t + u + x;
  endfunction
  assign y = f(a);
endmodule
