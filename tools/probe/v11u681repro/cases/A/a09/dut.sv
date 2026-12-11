module top(output int o);
  localparam int W [4] = '{2, 4, 9, 1};
  function automatic int F(input int a [4]);
    int i;
    F = 0;
    i = 0;
    while (i < 4) begin
      if (a[i] > 8) break;
      F = F + a[i];
      i = i + 1;
    end
  endfunction
  localparam int P = F(W);
  assign o = P;
endmodule
