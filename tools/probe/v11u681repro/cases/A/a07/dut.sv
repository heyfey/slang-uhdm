module top(output int o);
  localparam int W [2] = '{3, 6};
  function automatic int F(input int a [2]);
    F = 0;
    if (a[0] > 1) F = a[0] + a[1];
  endfunction
  localparam int P = F(W);
  assign o = P;
endmodule
