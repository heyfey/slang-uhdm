module dut(output int y);
  function automatic int f(int x);
    for (int i = 0; i < 4; i++)
      if (i == x) return 5;
    return 6;
  endfunction
  assign y = f(2);
endmodule
