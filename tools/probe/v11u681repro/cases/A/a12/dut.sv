module top(output int o);
  localparam int W [2] = '{3, 6};
  function automatic int F(input int a [2]);
    F = 1;
    if (a[1] > 5) return 8;
  endfunction
  localparam int P = F(W);
  assign o = P;
endmodule
