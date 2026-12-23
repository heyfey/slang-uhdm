package p;
  function automatic int f (int x, int y = 3); return x + y; endfunction
  function automatic int c (int x, int y = 2); return x <= 0 ? 0 : c(x - 1); endfunction
endpackage
module top(input int a, output int z);
  assign z = a;
endmodule
