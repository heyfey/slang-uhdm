module top(output int o);
  function automatic int f(int a, int b = 2); return a; endfunction
  assign o = f(1);
endmodule
