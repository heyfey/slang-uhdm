module dut(output int y);
  function automatic int f(int x);
    int t;
    t = 0;
    for (int i = 0; i < 300000; i++) t = t + 1;
    t = 5;
    return t + x;
  endfunction
  assign y = f(1);
endmodule
