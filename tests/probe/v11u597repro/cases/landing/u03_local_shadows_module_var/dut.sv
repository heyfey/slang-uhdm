module top(input logic c, input int a, output int o);
  int t;
  function automatic int f(input logic c, input int a);
    f = t;
    while (c) begin int t; t = a; f = t; break; end
  endfunction
  always_comb begin t = a; o = f(c, a); end
endmodule
