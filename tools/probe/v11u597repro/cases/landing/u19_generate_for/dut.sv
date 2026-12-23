module top(input logic c, input int a, output int o [2]);
  for (genvar g = 0; g < 2; g++) begin : gb
    function automatic int f(input logic c, input int a);
      f = a;
      if (c) begin int t; t = a + g; f = t; end
    endfunction
    assign o[g] = f(c, a);
  end
endmodule
