module dut (input int x, output int y);
  function automatic int bump(int a, int k = -1);
    return a + k;
  endfunction
  assign y = bump(x);
endmodule
