module dut(input int a, output int y);
  function automatic int f(int x);
    int t;
    t = 5;
    return t + x;
  endfunction
  assign y = f(a) + 1;
endmodule
