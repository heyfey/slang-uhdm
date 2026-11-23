module dut(output int y);
  function automatic int f(input int x);
    f = 2 ** x;
  endfunction
  int w = f(4);
  assign y = w;
endmodule
