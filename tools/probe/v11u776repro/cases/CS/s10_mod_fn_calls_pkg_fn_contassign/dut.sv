package p;
  function automatic int f (int x, int y = 3); return x + y; endfunction

endpackage
module top(input int a, output int z);
  function automatic int c (int x); return p::f(x); endfunction
  assign z = c(a);
endmodule
