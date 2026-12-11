module top(output int o [3]);
  localparam int W [3] = '{5, 1, 7};
  function automatic int F(input int a [3], input int k);
    F = 0;
    if (a[k] > 4) F = a[k];
  endfunction
  for (genvar i = 0; i < 3; i++) begin : g
    localparam int P = F(W, i);
    assign o[i] = P;
  end
endmodule
