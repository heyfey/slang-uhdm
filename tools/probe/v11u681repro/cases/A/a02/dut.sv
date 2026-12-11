module top(output int o);
  localparam byte W [3] = '{-3, 2, -1};
  function automatic int F(input byte a [3]);
    F = 9;
    if (a[2] < 0) F = 4;
  endfunction
  localparam int P = F(W);
  assign o = P;
endmodule
