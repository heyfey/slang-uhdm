module top(input int a, output int z);
  function automatic int f (int x, int y = 3); return x + y; endfunction
  always_comb z = (f(a));
endmodule
