module top(output int o);
  localparam logic [3:0] W [3] = '{4'd1, 4'bx01x, 4'd3};
  function automatic int F(input logic [3:0] a [3]);
    F = 9;
    if (a[0] == 4'd1) F = 4;
  endfunction
  localparam int P = F(W);
  assign o = P;
endmodule
