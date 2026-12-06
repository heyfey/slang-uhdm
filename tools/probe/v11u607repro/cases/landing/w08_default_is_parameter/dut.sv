module dut (input int x, output int y);
  localparam int P = 6;
  function automatic int bump(int a, int k = P);
    return a + k;
  endfunction
  assign y = bump(x);
endmodule
