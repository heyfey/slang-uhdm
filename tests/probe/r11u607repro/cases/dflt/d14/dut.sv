module top(input int i, output int y);
  function automatic int g(int p, int q = 3, int z = 4);
    return p + q + z;
  endfunction
  assign y = g(i, 1);
endmodule
