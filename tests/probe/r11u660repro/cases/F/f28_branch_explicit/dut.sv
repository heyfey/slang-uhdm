module top(output int o);
  function automatic int f(int a, int b = 2); if (a > 0) return b; else return a; endfunction
  assign o = f(1, 2);
endmodule
