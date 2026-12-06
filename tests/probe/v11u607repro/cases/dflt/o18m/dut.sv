module top(input int i, output int y);
  function automatic int g(int p, int q = 3);
    return p + q;
  endfunction
  localparam int L = g(1);
  function automatic int h(int x);
    return x + L;
  endfunction
  assign y = h(i);
endmodule
