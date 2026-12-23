package p;
  function automatic int f (int a, int b = 3); return a + b; endfunction
  function automatic int c (int x); return f(x); endfunction
endpackage
module top(input int a, output int z); assign z = p::c(a); endmodule
