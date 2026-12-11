package pk;
  localparam int W [3] = '{4, 5, 6};
  function automatic int F(input int a [3]);
    F = 1;
    if (a[2] == 6) F = 2;
  endfunction
  localparam int P = F(W);
endpackage
module top(output int o);
  assign o = pk::P;
endmodule
