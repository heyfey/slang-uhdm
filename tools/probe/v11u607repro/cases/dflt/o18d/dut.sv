module top(input int i, output int y);
  function automatic int g(int p, int q = 3);
    return p + q;
  endfunction
  function automatic int h(int x, int z = g(1));
    return x + z;
  endfunction
  assign y = h(i, 2);
endmodule
