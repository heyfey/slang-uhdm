module top(input logic c, input int a, output int o);
  function automatic int f(input logic c, input int a);
    f = 0;
    if (c)
      while (a > f) begin int t; t = f + 1; f = t; end
  endfunction
  assign o = f(c, a);
endmodule
