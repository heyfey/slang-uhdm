module top(input int i, output int y);
  function automatic int g(int p, int q = 3);
    return p + q;
  endfunction
  function automatic int h(int x);
    localparam int L = g(1);
    return x + L;
  endfunction
  assign y = h(i);
endmodule
