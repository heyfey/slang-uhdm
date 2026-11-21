module dut(input int a, output int y);
  function int f(int x);
    static int cnt = 0;
    int t;
    cnt = cnt + 1;
    t = 5;
    return t + x;
  endfunction
  assign y = f(a);
endmodule
