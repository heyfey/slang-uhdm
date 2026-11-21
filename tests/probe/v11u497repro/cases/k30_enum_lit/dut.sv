module dut(input int a, output int y);
  typedef enum int { RED = 1, GREEN = 2 } col_t;
  function automatic int f(int x);
    col_t c;
    int t;
    c = GREEN;
    t = 5;
    return t + x + c;
  endfunction
  assign y = f(a);
endmodule
