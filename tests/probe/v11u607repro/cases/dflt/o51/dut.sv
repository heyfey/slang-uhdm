module top(input int i, output int y);
  function static int g(int p, int q = 3);
    return p + q;
  endfunction
  assign y = g(i) + 1;
endmodule
