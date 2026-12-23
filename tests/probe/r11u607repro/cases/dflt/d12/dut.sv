module top(input int i, output int y);
  function automatic int g(int p, int q = 3);
    return p + q;
  endfunction
  localparam int G = g(1);
  assign y = G + i;
endmodule
