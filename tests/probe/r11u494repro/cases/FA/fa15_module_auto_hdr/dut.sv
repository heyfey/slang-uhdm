module automatic dut(input int a, output int y);
  function int f(int x);
    int t;
    t = x + 1;
    return t;
  endfunction
  assign y = f(a);
endmodule
