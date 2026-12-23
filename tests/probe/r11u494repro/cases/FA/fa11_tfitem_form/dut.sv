module dut(input int a, output int y);
  function automatic int f;
    input int x;
    int t;
    t = x + 1;
    return t;
  endfunction
  assign y = f(a);
endmodule
