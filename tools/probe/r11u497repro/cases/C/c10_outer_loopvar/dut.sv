module dut(output int y);
  function automatic int f(int x);
    int i, r;
    r = 0;
    for (i = 0; i < x; i++) r = r + 2;
    return r;
  endfunction
  assign y = f(3);
endmodule
