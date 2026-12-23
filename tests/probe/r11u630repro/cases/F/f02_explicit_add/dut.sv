module top(output int y1);
  function automatic int g(int p, int q = 3); return p + q; endfunction
  assign y1 = g(4, 3);
endmodule
