module dut (output int y);
  function automatic int scale(int a, int k = 7);
    return a * k;
  endfunction
  localparam int L = scale(4);
  assign y = L;
endmodule
