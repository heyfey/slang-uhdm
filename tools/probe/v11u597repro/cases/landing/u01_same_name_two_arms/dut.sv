module top(input logic c, input int a, output int o);
  function automatic int f(input logic c, input int a);
    if (c) begin int t; t = a + 1; return t; end
    else begin int t; t = a - 1; return t; end
  endfunction
  assign o = f(c, a);
endmodule
