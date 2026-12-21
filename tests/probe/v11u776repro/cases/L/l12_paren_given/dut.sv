module top(input int a, output int z);
  function automatic int f (int x, int y = 3); return x + y; endfunction
  assign z = (f(a, 4)) + 1;
endmodule
