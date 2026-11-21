module dut(output int y);
  function automatic int g(int x);
    int r;
    r = 0;
    for (int k = 0; k < 2; k++) r = r + x;
    return r;
  endfunction
  function automatic int f(int x);
    int r;
    r = 1;
    for (int k = 0; k < 2; k++) r = r + g(x);
    return r;
  endfunction
  assign y = f(1);
endmodule
