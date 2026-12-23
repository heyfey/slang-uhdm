package p;
  function automatic int f (int x, shortreal y = 2.0); return x + 1; endfunction
  function automatic int c (int x); return f(x); endfunction
endpackage
module top(input int a, output int z);
  assign z = a;
endmodule
