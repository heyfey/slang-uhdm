module top(output int o);
  localparam int W [2] = '{'h3, 'd5};
  function automatic int F(input int a [2]);
    F = 0;
    if (a[1] > 'h4) F = 'd12;
  endfunction
  localparam int P = F(W);
  assign o = P;
endmodule
