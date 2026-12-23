module dut(output int y);
  function automatic int g(int x);
    int v;
    v = 5;
    return v + x;
  endfunction
  function automatic int f(int x);
    int t;
    t = 6;
    return t + g(x);
  endfunction
  assign y = f(1);
endmodule
