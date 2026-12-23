module dut(input int a, input int b, output int y);
  function automatic int f(int x);
    int t;
    t = 5;
    return t + x;
  endfunction
  function automatic int g(int x);
    int u;
    u = 6;
    return u - x;
  endfunction
  assign y = f(a) ^ g(b);
endmodule
