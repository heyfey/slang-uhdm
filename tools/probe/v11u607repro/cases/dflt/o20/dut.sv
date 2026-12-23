module top(output int y);
  function automatic int g(int p, int q = 3);
    return p + q;
  endfunction
  localparam int L = $clog2(g(1));
  assign y = L;
endmodule
