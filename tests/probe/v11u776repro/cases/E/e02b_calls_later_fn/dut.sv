package p;
  function automatic int c (int x, int y = 2); return x <= 0 ? y : d(x - 1); endfunction
  function automatic int d (int x, int y = 2); return x + y; endfunction
endpackage
module top(input int a, output int z);
  assign z = a;
endmodule
