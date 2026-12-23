module top(output int o);
  function automatic int f(int a, int b = 2); return a + b; endfunction
  if (1) begin : g
    assign o = f(1);
  end
endmodule
