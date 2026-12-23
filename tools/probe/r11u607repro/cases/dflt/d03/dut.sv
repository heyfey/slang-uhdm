module top(input int i, output int y);
  function automatic int g(int p, logic [7:0] q = 3);
    return p + q;
  endfunction
  assign y = g(i);
endmodule
