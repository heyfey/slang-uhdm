package p;
  function automatic int f (int x, int y = 3); return x + y; endfunction
  function automatic int c (int x); return f(x); endfunction
endpackage
module top import p::*; (input int a, output int z);
  assign z = c(a);
endmodule
