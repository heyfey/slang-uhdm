module dut(input int a, output int y);
  int m;
  function automatic void f(int x);
    int t;
    t = 5;
    m = t + x;
  endfunction
  always_comb f(a);
  assign y = m;
endmodule
