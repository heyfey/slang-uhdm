module dut(output int y);
  function automatic int g(int z);
    int t;
    t = 5;
    return t + z;
  endfunction
  function automatic int f(int x);
    int t;
    t = 6;
    return t + g(x);
  endfunction
  assign y = f(1);
endmodule
