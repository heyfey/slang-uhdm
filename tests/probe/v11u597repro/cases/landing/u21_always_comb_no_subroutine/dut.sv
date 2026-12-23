module top(input logic c, input int a, output int o);
  always_comb begin
    o = 0;
    if (c) begin int t; t = a; o = t; end
    while (0) begin int w; w = a; o = w; end
  end
endmodule
