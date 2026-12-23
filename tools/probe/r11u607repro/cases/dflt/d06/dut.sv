module top(input int i, output int y);
  localparam int A = 2;
  function automatic int g(int p, int q = A + 1);
    return p + q;
  endfunction
  assign y = g(i);
endmodule
