package pk;
  localparam int W = 6;
  function automatic int F(input int a);
    F = 1;
    if (a == 6) F = 2;
  endfunction
  localparam int P = F(W);
endpackage
module top(output int o);
  assign o = pk::P;
endmodule
