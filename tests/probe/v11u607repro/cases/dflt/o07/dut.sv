module top(input int i, output int y);
  assign y = g(i);
  function automatic int g(int p, int q = 3);
    return p + q;
  endfunction
endmodule
