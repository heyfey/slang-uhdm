module dut(input int a, output int y);
  function automatic int f(int x);
    static int s = 3;
    automatic int u;
    u = x + s;
    return u;
  endfunction
  assign y = f(a);
endmodule
