module dut (input int x, output int y, y2);
  function automatic int bump(int a, int k = 9);
    return a + k;
  endfunction
  always_comb y = bump(x);
  assign y2 = bump(x);
endmodule
