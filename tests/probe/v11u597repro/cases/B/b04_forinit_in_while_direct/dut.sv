module dut(input int a, output int y);
  function automatic int f(int x);
    int r;
    r = x;
    while (r > 9) for (int i = 0; i < 2; i++) r = r + i;
    return r;
  endfunction
  assign y = f(a);
endmodule
