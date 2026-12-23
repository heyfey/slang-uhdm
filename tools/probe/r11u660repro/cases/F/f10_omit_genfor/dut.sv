module top(output int o [3]);
  function automatic int f(int a, int b = 2); return a + b; endfunction
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i] = f(1);
  end
endmodule
