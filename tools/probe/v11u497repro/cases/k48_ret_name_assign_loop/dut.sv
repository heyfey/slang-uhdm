module dut(output int y);
  function automatic int f(int x);
    f = 0;
    for (int i = 0; i < x; i++) f = f + 2;
  endfunction
  assign y = f(3);
endmodule
