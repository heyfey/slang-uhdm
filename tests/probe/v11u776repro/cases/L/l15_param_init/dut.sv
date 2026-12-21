module top(input int a, output int z);
  function automatic int f (int x, int y = 3); return x + y; endfunction
  parameter int PP = (f(1));
  assign z = PP;
endmodule
