module dut(output int y);
  function automatic int f(int x);
    int r;
    r = 0;
    for (int i = 0; i < 3; i++) r = r + x;
    return r;
  endfunction
  assign y = f(2);
endmodule
