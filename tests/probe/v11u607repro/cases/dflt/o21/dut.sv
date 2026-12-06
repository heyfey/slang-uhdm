module top(input int i, output int y);
  function automatic int g(int p, int q = 3);
    return p + q;
  endfunction
  initial void'(g(i));
  assign y = i;
endmodule
