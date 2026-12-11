module top(output int o);
  localparam int W [2:0] = '{1, 2, 3};
  function automatic int F(input int a [0:2]);
    F = 9;
    if (a[0] == 1) F = 4;
  endfunction
  localparam int P = F(W);
  assign o = P;
endmodule
