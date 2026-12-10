module top(output int o);
  function automatic int f(int a, int b); return a + b; endfunction
  if (1) begin : g
    assign o = f(32'd1, 3);
  end
endmodule
