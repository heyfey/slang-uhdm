module top(input int i, output int y);
  localparam int A = 3;
  function automatic int g(int p, int q = A);
    return p + q;
  endfunction
  assign y = g(i);
endmodule
