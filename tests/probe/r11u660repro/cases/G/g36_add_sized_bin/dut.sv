module top(output int o);
  function automatic int f(int a, int b); return a + b; endfunction
  assign o = f(2'b01, 3);
endmodule
