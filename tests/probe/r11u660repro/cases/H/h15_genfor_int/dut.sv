module top(output int o [3]);
  function automatic int f(int a, int b); return a - b; endfunction
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i] = f(5, 3);
  end
endmodule
