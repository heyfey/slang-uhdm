module top(input int i, output int y);
  function automatic int g(int p, int q = 8'd3);
    return p + q;
  endfunction
  assign y = g(i);
endmodule
