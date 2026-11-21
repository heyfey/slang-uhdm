module dut(output int y);
  function automatic int g(int x);
    int t;
    t = 3;
    return t + x;
  endfunction
  function automatic int f(int x);
    int u;
    if (g(x) > 1) u = 6;
    else u = 7;
    return u;
  endfunction
  assign y = f(2);
endmodule
