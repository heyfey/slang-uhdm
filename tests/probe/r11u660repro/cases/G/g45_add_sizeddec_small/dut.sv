module top(output int o);
  function automatic int f(int a, int b); return a + b; endfunction
  assign o = f(4'd1, 3);
endmodule
