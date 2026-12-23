module dut(input int a, output int y);
  function automatic int f(int x);
    int t = x;
    logic [3:0] m = 4'd2, n;
    n = m;
    return t + n;
  endfunction
  assign y = f(a);
endmodule
