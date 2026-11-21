module dut(input int a, output int y);
  function automatic int f(int x);
    x = 7;
    return x;
  endfunction
  assign y = f(a);
endmodule
