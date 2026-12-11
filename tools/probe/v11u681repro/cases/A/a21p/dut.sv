package pk;
  function automatic int F(input int a [3]);
    F = 1;
    if (a[2] == 6) F = 2;
  endfunction
endpackage
module top(output int o);
  localparam int W [3] = '{4, 5, 6};
  assign o = pk::F(W);
endmodule
