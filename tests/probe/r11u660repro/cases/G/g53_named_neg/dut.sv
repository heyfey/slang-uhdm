module top(output int o);
  function automatic int f(int a, int b); return a + b; endfunction
  assign o = f(.b(3), .a(-1));
endmodule
