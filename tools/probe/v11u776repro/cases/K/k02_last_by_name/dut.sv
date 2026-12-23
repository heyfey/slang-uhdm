package p;
  function automatic int f (int x, int y = 3, int w = 4); return x; endfunction
  function automatic int c (int x); return f(x, .w(5)); endfunction
endpackage
module top(input int a, output int z);
  assign z = a;
endmodule
