module top(output int o);
  function automatic int f(int a, int b); return a + b; endfunction
  assign o = f(.a(1), .b(3));
endmodule
