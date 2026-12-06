module top(input int i, output int y);
  function automatic int g(int p, int q = 3);
    return p + q;
  endfunction
  function automatic int h(int x);
    return x + 1;
  endfunction
  assign y = h(g(i));
endmodule
