module dut(input int a, output int y);
  function automatic int f(int x);
    return 7;
  endfunction
  assign y = f(a);
endmodule
