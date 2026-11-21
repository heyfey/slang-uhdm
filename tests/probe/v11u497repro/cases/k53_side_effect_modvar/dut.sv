module dut(input int a, output int y, output int z);
  int m;
  function automatic int f(int x);
    int t;
    m = 9;
    t = 5;
    return t + x;
  endfunction
  assign y = f(a);
  assign z = m;
endmodule
