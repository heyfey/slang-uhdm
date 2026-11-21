module dut(input int a, output int y);
  function automatic int f(int x);
    f = 9;
  endfunction
  assign y = f(a);
endmodule
