module dut(input int a, output int y);
  function automatic int fact(int n);
    int t;
    t = 1;
    if (n <= 1) return t;
    return n * fact(n - 1);
  endfunction
  assign y = fact(4);
endmodule
