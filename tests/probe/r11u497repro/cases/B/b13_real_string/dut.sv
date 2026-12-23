module dut(input int a, output int y);
  function automatic int f(int x);
    real r;
    int t;
    r = 1.5;
    t = 5;
    return t + x;
  endfunction
  assign y = f(a);
endmodule
