module top(output int o);
  function automatic int unsigned f(int a, int b); return a + b; endfunction
  assign o = f(-1, 3);
endmodule
