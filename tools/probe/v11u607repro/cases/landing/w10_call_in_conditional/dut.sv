module dut (input logic sel, input int x, output int y);
  function automatic int bump(int a, int k = 9);
    return a + k;
  endfunction
  assign y = sel ? bump(x) : 0;
endmodule
