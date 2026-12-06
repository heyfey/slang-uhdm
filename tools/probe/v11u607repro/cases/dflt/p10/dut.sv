module top(input int i, output int y);
  function automatic int g(int p, int q = 3);
    return p + q;
  endfunction
  logic [31:0] w = g(i);
  assign y = w;
endmodule
