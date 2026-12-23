module top(input int i, output int y);
  function automatic int g(int p, int q = 3'b101);
    return p + q;
  endfunction
  assign y = g(i);
endmodule
